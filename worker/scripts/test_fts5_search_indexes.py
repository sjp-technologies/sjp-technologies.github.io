#!/usr/bin/env python3
"""Local regression test for MediSondhan D1 FTS5 migration and sync triggers."""

from pathlib import Path
import sqlite3

ROOT = Path(__file__).resolve().parents[1]
MIGRATION = ROOT / "migrations" / "0077_add_fts5_search_indexes.sql"


def expect_match(db: sqlite3.Connection, table: str, query: str, expected: bool) -> None:
    found = db.execute(
        f"SELECT rowid FROM {table} WHERE {table} MATCH ?", (query,)
    ).fetchone() is not None
    if found != expected:
        raise AssertionError(
            f"{table} MATCH {query!r}: expected {expected}, got {found}"
        )


def main() -> None:
    db = sqlite3.connect(":memory:")
    db.executescript(
        """
        CREATE TABLE search_index (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          display_bn TEXT, display_en TEXT,
          aliases_bn_json TEXT NOT NULL DEFAULT '[]',
          aliases_en_json TEXT NOT NULL DEFAULT '[]',
          aliases_banglish_json TEXT NOT NULL DEFAULT '[]',
          normalized_tokens TEXT NOT NULL DEFAULT '',
          searchable_text TEXT NOT NULL DEFAULT ''
        );
        CREATE TABLE medicine_brands (
          brand_name_bn TEXT, brand_name_en TEXT,
          manufacturer_name_bn TEXT, manufacturer_name_en TEXT,
          aliases_bn_json TEXT NOT NULL DEFAULT '[]',
          aliases_en_json TEXT NOT NULL DEFAULT '[]',
          aliases_banglish_json TEXT NOT NULL DEFAULT '[]'
        );
        """
    )
    db.executescript(MIGRATION.read_text(encoding="utf-8"))

    cursor = db.execute(
        """INSERT INTO search_index
        (display_bn,display_en,aliases_bn_json,aliases_en_json,
         aliases_banglish_json,normalized_tokens,searchable_text)
        VALUES (?,?,?,?,?,?,?)""",
        (
            "ডা. শাফিকুস সালেহীন",
            "Dr. Shafiqus Saleheen",
            '["শাফিকুস"]',
            '["Shafiqus"]',
            '["shafiqus saleheen"]',
            "shafiqus saleheen",
            "neurology",
        ),
    )
    doctor_id = cursor.lastrowid
    expect_match(db, "search_index_fts", '"শাফিকুস"*', True)
    expect_match(db, "search_index_fts", '"shafiqus"*', True)
    expect_match(db, "search_index_fts", '"saleheen"*', True)

    db.execute(
        "UPDATE search_index SET display_en='Dr. Updated Neurologist', aliases_en_json='[]', aliases_banglish_json='[]', normalized_tokens='updated neurologist' WHERE id=?",
        (doctor_id,),
    )
    expect_match(db, "search_index_fts", '"updated"*', True)
    expect_match(db, "search_index_fts", '"shafiqus"*', False)

    db.execute("DELETE FROM search_index WHERE id=?", (doctor_id,))
    expect_match(db, "search_index_fts", '"updated"*', False)

    brand_cursor = db.execute(
        """INSERT INTO medicine_brands
        (brand_name_bn,brand_name_en,manufacturer_name_bn,manufacturer_name_en,
         aliases_bn_json,aliases_en_json,aliases_banglish_json)
        VALUES (?,?,?,?,?,?,?)""",
        ("এইস", "Ace", "এসকেএফ", "SK+F", '["এইস"]', '["Ace"]', '["eis"]'),
    )
    brand_rowid = brand_cursor.lastrowid
    expect_match(db, "medicine_brands_fts", '"ace"*', True)
    expect_match(db, "medicine_brands_fts", '"eis"*', True)

    db.execute(
        "UPDATE medicine_brands SET brand_name_en='Ace Plus', aliases_en_json='[]', aliases_banglish_json='[]' WHERE rowid=?",
        (brand_rowid,),
    )
    expect_match(db, "medicine_brands_fts", '"plus"*', True)
    expect_match(db, "medicine_brands_fts", '"ace"*', False)

    db.execute("DELETE FROM medicine_brands WHERE rowid=?", (brand_rowid,))
    expect_match(db, "medicine_brands_fts", '"plus"*', False)
    print("PASS: FTS5 migration, Bengali/English/Banglish prefix search, and insert/update/delete triggers")


if __name__ == "__main__":
    main()
