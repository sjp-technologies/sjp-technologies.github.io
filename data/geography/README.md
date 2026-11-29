# MediSondhan — Bangladesh Geography Folder Index

The canonical geography hierarchy is stored in `bangladesh-hierarchy.json` and mirrored in the Dev D1 table `geography_nodes`.

## Folder hierarchy

```text
Bangladesh (BD)
└── Division (8)
    └── District (64)
        └── Upazila (495)
            └── Future local folders: City Corporation / Thana / Area / Union
                ├── Doctors
                ├── Hospitals
                ├── Clinics
                └── Diagnostic Centres
```

## Stable IDs and duplicate prevention

- Source IDs are retained as stable IDs, namespaced in the database as `geo-<source-id>`.
- Every node has a unique `source_code` and unique `folder_path`.
- Every district/upazila has a `parent_id`; a node cannot be placed in two parent folders.
- Doctors, facilities and search records have nullable `geography_node_id` foreign-key columns.
- Do not create a new geography row because of a spelling variation. Add Bengali/English/Banglish aliases to the existing node.
- Existing Chattogram facility/doctor records are not auto-mapped by fuzzy text; mapping requires a verified match.
- New batches must check the stable ID and source code before insertion and use `INSERT OR IGNORE` only after duplicate review.

## Current seed

8 divisions + 64 districts + 495 upazilas = 567 geography nodes. These are reference geography records, not healthcare listings. Their initial status is `pending_review` until cross-checked against authoritative government records.

## Source and licence

Open Admin Data — Bangladesh Administrative Divisions: https://github.com/open-admin-data/bangladesh-administrative-divisions  
Licence: CC-BY-4.0. The national hierarchy is independently cross-checkable against the Bangladesh NSDI catalogue (Survey of Bangladesh maps for 8 divisions, 64 districts and 495 upazilas).

## Workflow

1. Geography master is canonical; JSON is the human-readable backup/index.
2. Daily healthcare batches must include geography node ID, source reference, retrieval date and review status.
3. Production publication remains separate and requires explicit approval.


## Other divisional-capital city corporation folders

- Added parent-level folders for Dhaka North, Dhaka South, Rajshahi, Khulna, Barishal, Sylhet, Rangpur and Mymensingh City Corporations.
- Seed migration: `0048_divisional_city_corporation_folders.sql`; audit index: `divisional-city-corporations.json`.
- Names and available ordinary-ward counts were cross-checked against the Local Government Division city-corporation directory. Mymensingh City Corporation is separately present in the LGD organization directory; the current LGD table does not provide its ward count.
- These are parent folders only. No ward, thana, zone or boundary polygon was fabricated. Each city requires its own official ward list/map and thana/jurisdiction evidence before child folders can be added.


## Healthcare search geography policy (focused scope)

- Keep national divisions, districts and upazilas as the broad geographic backbone.
- In major cities, use city corporation plus a small set of broad, useful area folders only where they help people find major hospitals, clinics and doctors.
- Do not create ward-by-ward or narrow-lane folders by default. Add a smaller locality only when it is a meaningful hospital/medical-search destination and supported by reliable data.
- Prioritize major public/private hospitals, medical colleges, specialist centres, diagnostic networks and verified doctors. Record facility address/area against the existing broad geography ID; do not invent ward/thana boundaries.
- Thana/ward boundary GIS work is out of scope unless a specific healthcare-search feature later requires it.
- Migration `0049_remove_unneeded_chattogram_ward_folders.sql` removes the unnecessary ward nodes if an earlier deployment applied them.
