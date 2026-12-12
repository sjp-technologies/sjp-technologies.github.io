import test from "node:test";
import assert from "node:assert/strict";
import { handlePublicRegistrationRequest } from "./public-registration.js";

class FakeDB {
  users=new Map(); sessions=new Map(); limits=new Map(); doctors=new Map(); medicines=new Map(); checks=new Map(); publishedDoctors=new Map(); genericRecords=new Map(); publishedBrands=new Map();
  async batch(statements){for(const statement of statements)await statement.run();return {success:true};}
  prepare(sql) {
    let args=[];
    const db=this;
    return {
      bind(...values){args=values;return this;},
      async run(){
        if(sql.includes("INSERT INTO public_auth_rate_limits")){
          const key=args.slice(0,3).join("|");db.limits.set(key,(db.limits.get(key)||0)+1);
        } else if(sql.includes("INSERT INTO public_users")){
          db.users.set(args[0],{id:args[0],email:args[1],email_normalized:args[2],password_hash:args[3],account_status:"active",email_verified_at:null});
        } else if(sql.includes("INSERT INTO public_user_sessions")){
          db.sessions.set(args[0],{session_token_hash:args[0],user_id:args[1],expires_at:args[2],revoked_at:null});
        } else if(sql.includes("UPDATE public_user_sessions SET revoked_at")){
          const row=db.sessions.get(args[1]);if(row)row.revoked_at=args[0];
        } else if(sql.includes("INSERT INTO doctor_submissions")){
          db.doctors.set(args[0],{id:args[0],submitted_by_user_id:args[1],submitter_role:args[2],professional_category:args[3],registration_authority:args[4],registration_number_normalized:args[5],designation:args[6],workplaces_json:args[7],payload_json:args[8],status:"pending_review",professional_verification_status:"not_checked",created_at:args[9],updated_at:args[10]});
        } else if(sql.includes("INSERT INTO medicine_submissions")){
          db.medicines.set(args[0],{id:args[0],submitted_by_user_id:args[1],payload_json:args[2],status:"pending_review",created_at:args[3],updated_at:args[4]});
        } else if(sql.includes("INSERT INTO doctor_verification_checks")){
          db.checks.set(args[0],{id:args[0],doctor_submission_id:args[1],result:args[4]});
        } else if(sql.includes("UPDATE doctor_submissions SET professional_verification_status")){
          const row=db.doctors.get(args[2]);if(row){row.professional_verification_status=args[0];}
        } else if(sql.includes("INSERT INTO doctors(")){
          db.publishedDoctors.set(args[0],{id:args[0],registration_authority:args[15],registration_number_normalized:args[16],verification_status:"verified"});
        } else if(sql.includes("INSERT INTO medicine_brands(")){
          db.publishedBrands.set(args[0],{id:args[0],medicine_id:args[1],brand_name_en:args[3],verification_status:"verified",product_details_json:args[11],price_min_amount:args[12],price_max_amount:args[13],price_pack_size:args[14]});
        } else if(sql.includes("UPDATE doctor_submissions SET status=")){
          const approved=sql.includes("status='approved'");const row=db.doctors.get(args[approved?3:4]);if(row){row.status=approved?"approved":args[0];row.review_note=approved?args[0]:args[1];}
        } else if(sql.includes("UPDATE medicine_submissions SET status=")){
          const approved=sql.includes("status='approved'");const row=db.medicines.get(args[approved?3:4]);if(row){row.status=approved?"approved":args[0];row.review_note=approved?args[0]:args[1];}
        }
        return {success:true};
      },
      async first(){
        if(sql.includes("SELECT request_count"))return {request_count:db.limits.get(args.join("|"))||0};
        if(sql.includes("SELECT id FROM public_users WHERE email_normalized"))return [...db.users.values()].find(x=>x.email_normalized===args[0])||null;
        if(sql.includes("SELECT id,email,password_hash,account_status"))return [...db.users.values()].find(x=>x.email_normalized===args[0])||null;
        if(sql.includes("JOIN public_users u ON u.id=s.user_id")){
          const session=db.sessions.get(args[0]);if(!session||session.revoked_at)return null;
          const user=db.users.get(session.user_id);return user?{...session,email:user.email,account_status:user.account_status}:null;
        }
        if(sql.includes("SELECT * FROM doctor_submissions WHERE id="))return db.doctors.get(args[0])||null;
        if(sql.includes("SELECT * FROM medicine_submissions WHERE id="))return db.medicines.get(args[0])||null;
        if(sql.includes("SELECT id FROM doctors WHERE registration_authority"))return [...db.publishedDoctors.values()].find(x=>x.registration_authority===args[0]&&x.registration_number_normalized===args[1])||null;
        if(sql.includes("SELECT id,generic_name_en,verification_status FROM medicines"))return db.genericRecords.get(String(args[0]).toLowerCase())||null;
        if(sql.includes("SELECT id FROM medicine_brands WHERE medicine_id="))return [...db.publishedBrands.values()].find(x=>x.medicine_id===args[0]&&x.brand_name_en===args[1])||null;
        if(sql.includes("FROM doctor_submissions WHERE registration_authority"))return [...db.doctors.values()].find(x=>x.registration_authority===args[0]&&x.registration_number_normalized===args[1]&&x.status!=="rejected")||null;
        if(sql.includes("SELECT id,professional_category,registration_authority FROM doctor_submissions")){const row=db.doctors.get(args[0]);return row?{id:row.id,professional_category:row.professional_category,registration_authority:row.registration_authority}:null;}
        return null;
      },
      async all(){
        if(sql.includes("FROM doctor_submissions WHERE submitted_by_user_id"))return {results:[...db.doctors.values()].filter(x=>x.submitted_by_user_id===args[0])};
        if(sql.includes("FROM medicine_submissions WHERE submitted_by_user_id"))return {results:[...db.medicines.values()].filter(x=>x.submitted_by_user_id===args[0])};
        if(sql.includes("FROM doctor_submissions WHERE status="))return {results:[...db.doctors.values()].filter(x=>x.status===args[0])};
        if(sql.includes("FROM medicine_submissions WHERE status="))return {results:[...db.medicines.values()].filter(x=>x.status===args[0])};
        return {results:[]};
      }
    };
  }
}
const corsHeaders=()=>({"Access-Control-Allow-Origin":"*","Access-Control-Allow-Methods":"GET, POST, OPTIONS","Access-Control-Allow-Headers":"Content-Type, Authorization","Content-Type":"application/json"});
const env={MEDISONDHAN_JOURNAL:{}};
function request(path,method="POST",body={},token=""){
  const headers={Origin:"https://medisondhan.github.io","Content-Type":"application/json"};
  if(token)headers.Authorization="Bearer "+token;
  return new Request("https://worker.example"+path,{method,headers,body:method==="GET"||method==="OPTIONS"?undefined:JSON.stringify(body)});
}
async function call(db,path,method="POST",body={},token="",isAdmin=async()=>false){
  return handlePublicRegistrationRequest({request:request(path,method,body,token),env,db,corsHeaders,isAdmin});
}

test("email/password account registration and login issue a bearer session",async()=>{
  const db=new FakeDB();
  const reg=await call(db,"/health-platform/auth/register","POST",{email:"Doctor@Example.com",password:"StrongPass123",terms_accepted:true});
  assert.equal(reg.status,201);
  assert.equal((await reg.json()).ok,true);
  const stored=[...db.users.values()][0];
  assert.equal(stored.email_normalized,"doctor@example.com");
  assert.notEqual(stored.password_hash,"StrongPass123");
  const login=await call(db,"/health-platform/auth/login","POST",{email:"doctor@example.com",password:"StrongPass123",terms_accepted:true});
  assert.equal(login.status,200);
  const data=await login.json();
  assert.ok(data.token);
  const session=await call(db,"/health-platform/auth/session","GET",{},data.token);
  assert.equal(session.status,200);
  assert.equal((await session.json()).user.email,"doctor@example.com");
  await call(db,"/health-platform/auth/logout","POST",{},data.token);
  const after=await call(db,"/health-platform/auth/session","GET",{},data.token);
  assert.equal(after.status,401);
});

test("doctor submission requires mandatory professional and workplace details and stays pending",async()=>{
  const db=new FakeDB();
  await call(db,"/health-platform/auth/register","POST",{email:"doctor@example.com",password:"StrongPass123",terms_accepted:true});
  const login=await call(db,"/health-platform/auth/login","POST",{email:"doctor@example.com",password:"StrongPass123"});
  const token=(await login.json()).token;
  const invalid=await call(db,"/health-platform/doctor-submissions","POST",{full_name:"Dr Test",professional_category:"mbbs",qualification:"MBBS",specialty:"Medicine",contact_phone:"01700000000",designation:"Consultant",registration_number:"A-123",workplaces:["Hospital"],consent:true},token);
  assert.equal(invalid.status,400,"institution is mandatory");
  const valid=await call(db,"/health-platform/doctor-submissions","POST",{full_name:"Dr Test",professional_category:"mbbs",qualification:"MBBS",specialty:"Medicine",contact_phone:"01700000000",institution:"Medical College",designation:"Consultant",registration_number:"A-123",workplaces:["Hospital"],consent:true},token);
  assert.equal(valid.status,201);
  assert.equal([...db.doctors.values()][0].status,"pending_review");
});

test("medicine submission requires product fields and a valid minimum price",async()=>{
  const db=new FakeDB();
  await call(db,"/health-platform/auth/register","POST",{email:"user@example.com",password:"StrongPass123",terms_accepted:true});
  const login=await call(db,"/health-platform/auth/login","POST",{email:"user@example.com",password:"StrongPass123",terms_accepted:true});
  const token=(await login.json()).token;
  const invalid=await call(db,"/health-platform/medicine-submissions","POST",{generic_name:"Paracetamol",brand_name:"Test",manufacturer:"Maker",composition:"Paracetamol",strength:"500 mg",dosage_form:"Tablet",route:"Oral",pack_size:"10 tablets",price_min_amount:0,price_unit:"per pack",consent:true},token);
  assert.equal(invalid.status,400);
  const valid=await call(db,"/health-platform/medicine-submissions","POST",{generic_name:"Paracetamol",brand_name:"Test",manufacturer:"Maker",composition:"Paracetamol",strength:"500 mg",dosage_form:"Tablet",route:"Oral",pack_size:"10 tablets",price_min_amount:20,price_unit:"per pack",consent:true},token);
  assert.equal(valid.status,201);
  assert.equal([...db.medicines.values()][0].status,"pending_review");
});

test("admin submission queues reject unauthenticated requests",async()=>{
  const db=new FakeDB();
  const result=await call(db,"/admin/doctor-submissions","GET");
  assert.equal(result.status,401);
});

test("doctor credential verification requires confirmed identity and records evidence without approving publication",async()=>{
  const db=new FakeDB();
  await call(db,"/health-platform/auth/register","POST",{email:"verify@example.com",password:"StrongPass123",terms_accepted:true});
  const login=await call(db,"/health-platform/auth/login","POST",{email:"verify@example.com",password:"StrongPass123"});
  const token=(await login.json()).token;
  const submitted=await call(db,"/health-platform/doctor-submissions","POST",{full_name:"Dr Verify",professional_category:"mbbs",qualification:"MBBS",specialty:"Medicine",contact_phone:"01700000000",institution:"Medical College",designation:"Consultant",registration_number:"BM-123",workplaces:["Hospital"],consent:true},token);
  const id=(await submitted.json()).id;
  const admin=async()=>true;
  const rejectedAttempt=await call(db,"/admin/doctor-submission-verification","POST",{id,method:"official_public_register",result:"match_candidate",admin_decision:"verified"}, "",admin);
  assert.equal(rejectedAttempt.status,400);
  const verified=await call(db,"/admin/doctor-submission-verification","POST",{id,method:"official_public_register",result:"confirmed",source_reference:"BM&DC official register record",discrepancy_note:"Official register name and registration number match.",admin_decision:"verified"}, "",admin);
  assert.equal(verified.status,200);
  const result=await verified.json();
  assert.equal(result.professional_verification_status,"verified");
  assert.equal(result.submission_status,"pending_review");
  assert.equal(db.doctors.get(id).status,"pending_review");
  assert.equal(db.checks.size,1);
});

test("doctor publication is blocked until confirmed professional verification and then indexes the doctor",async()=>{
 const db=new FakeDB();
 await call(db,"/health-platform/auth/register","POST",{email:"publishdoctor@example.com",password:"StrongPass123",terms_accepted:true});
 const login=await call(db,"/health-platform/auth/login","POST",{email:"publishdoctor@example.com",password:"StrongPass123"});
 const token=(await login.json()).token;
 const submitted=await call(db,"/health-platform/doctor-submissions","POST",{full_name:"Dr Publish",professional_category:"mbbs",qualification:"MBBS",specialty:"Medicine",contact_phone:"01700000000",institution:"Medical College",designation:"Consultant",registration_number:"BM-PUB-1",workplaces:["City Hospital"],consent:true},token);
 const id=(await submitted.json()).id, admin=async()=>true;
 const blocked=await call(db,"/admin/doctor-submission-approve","POST",{id,note:"Approved after complete review."},"",admin);
 assert.equal(blocked.status,409);
 await call(db,"/admin/doctor-submission-verification","POST",{id,method:"official_public_register",result:"confirmed",source_reference:"https://official.example/register",discrepancy_note:"Name and registration number confirmed in official register.",admin_decision:"verified"},"",admin);
 const published=await call(db,"/admin/doctor-submission-approve","POST",{id,note:"Professional identity verified; profile reviewed."},"",admin);
 assert.equal(published.status,200);
 assert.equal((await published.json()).published,true);
 assert.equal(db.publishedDoctors.size,1);
 assert.equal(db.doctors.get(id).status,"approved");
});

test("medicine publication requires a verified generic and stores brand price range",async()=>{
 const db=new FakeDB();
 db.genericRecords.set("paracetamol",{id:"GEN-PARA",generic_name_en:"Paracetamol",verification_status:"verified"});
 await call(db,"/health-platform/auth/register","POST",{email:"publishmedicine@example.com",password:"StrongPass123",terms_accepted:true});
 const login=await call(db,"/health-platform/auth/login","POST",{email:"publishmedicine@example.com",password:"StrongPass123"});
 const token=(await login.json()).token;
 const submitted=await call(db,"/health-platform/medicine-submissions","POST",{generic_name:"Paracetamol",brand_name:"Sample",manufacturer:"Maker Ltd",composition:"Paracetamol 500 mg",strength:"500 mg",dosage_form:"Tablet",route:"Oral",pack_size:"10 tablets",price_min_amount:20,price_max_amount:22,price_unit:"per pack",consent:true},token);
 const id=(await submitted.json()).id, admin=async()=>true;
 const published=await call(db,"/admin/medicine-submission-approve","POST",{id,note:"Existing verified generic profile matched; brand details reviewed."},"",admin);
 assert.equal(published.status,200);
 assert.equal(db.publishedBrands.size,1);
 const brand=[...db.publishedBrands.values()][0];
 assert.equal(brand.price_min_amount,20);
 assert.equal(brand.price_max_amount,22);
 assert.equal(db.medicines.get(id).status,"approved");
});

test("medicine publication blocks new generic without a verified clinical profile",async()=>{
 const db=new FakeDB();
 await call(db,"/health-platform/auth/register","POST",{email:"newgeneric@example.com",password:"StrongPass123",terms_accepted:true});
 const login=await call(db,"/health-platform/auth/login","POST",{email:"newgeneric@example.com",password:"StrongPass123"});
 const token=(await login.json()).token;
 const submitted=await call(db,"/health-platform/medicine-submissions","POST",{generic_name:"New Generic",brand_name:"Sample",manufacturer:"Maker Ltd",composition:"New Generic",strength:"10 mg",dosage_form:"Tablet",route:"Oral",pack_size:"10 tablets",price_min_amount:20,price_unit:"per pack",consent:true},token);
 const id=(await submitted.json()).id, admin=async()=>true;
 const result=await call(db,"/admin/medicine-submission-approve","POST",{id,note:"Reviewed but generic clinical profile is not yet curated."},"",admin);
 assert.equal(result.status,409);
 assert.equal(db.publishedBrands.size,0);
});
