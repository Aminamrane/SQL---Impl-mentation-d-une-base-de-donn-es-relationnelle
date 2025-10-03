#!/usr/bin/env python3
import argparse, csv, sys
import psycopg2

REQUEST = {
  "Request_1": "SELECT t.name_type AS type, COUNT(*) AS count FROM pokemontype pt JOIN types t ON t.type_id=pt.type_id GROUP BY t.name_type ORDER BY count DESC, t.name_type;",
  "Request_2": "SELECT p.name, p.base_total FROM pokemon p WHERE p.base_total>600 ORDER BY p.base_total DESC, p.name;",
  "Request_3": "SELECT t.name_type AS type, AVG(p.base_total) AS average_base_total FROM pokemontype pt JOIN types t ON t.type_id=pt.type_id JOIN pokemon p ON p.pokedex_number=pt.pokedex_number GROUP BY t.name_type ORDER BY average_base_total ASC, t.name_type;",
  "Request_4": "SELECT p.name, p.base_total FROM pokemon p JOIN pokemonability pa ON pa.pokedex_number=p.pokedex_number JOIN abilities a ON a.ability_id=pa.ability_id WHERE a.name_ability='Overgrow' ORDER BY p.base_total DESC, p.name;",
  "Request_5": "SELECT p.name, (ARRAY_AGG(t.name_type ORDER BY t.name_type))[1] AS primary_type, (ARRAY_AGG(t.name_type ORDER BY t.name_type))[2] AS secondary_type FROM pokemon p LEFT JOIN pokemontype pt ON pt.pokedex_number=p.pokedex_number LEFT JOIN types t ON t.type_id=pt.type_id GROUP BY p.pokedex_number, p.name ORDER BY p.name;",
  "Request_6": "SELECT p.name, p.generation, p.base_total AS total_stats FROM pokemon p JOIN (SELECT generation, AVG(base_total) AS avg_gen FROM pokemon GROUP BY generation) g ON g.generation=p.generation WHERE p.base_total>g.avg_gen ORDER BY p.generation, p.pokedex_number;",
  "Request_7": "SELECT p.name, s.attack FROM pokemon p JOIN stats s USING(pokedex_number) JOIN pokemontype pt USING(pokedex_number) JOIN types t ON t.type_id=pt.type_id WHERE t.name_type='fire' AND s.attack>100 ORDER BY p.pokedex_number;",
  "Request_8": "SELECT p.name AS pokemon_name, p.generation AS pokemon_generation, p.base_total AS total_stats, CASE WHEN p.base_total>=AVG(p.base_total) OVER(PARTITION BY p.generation) THEN 'Supérieur ou égal à la moyenne' ELSE 'Inférieur à la moyenne' END AS total_stats_comparison FROM pokemon p ORDER BY p.generation, p.pokedex_number;"
}

def run_request(cur, sql):
    cur.execute(sql)
    rows = cur.fetchall()
    headers = [d[0] for d in cur.description]
    return headers, rows

def print_table(title, headers, rows, out=sys.stdout):
    print(f"\n--- {title} ---", file=out)
    print(" | ".join(headers), file=out)
    for r in rows:
        print(" | ".join("" if v is None else str(v) for v in r), file=out)

def write_csv(path, headers, rows):
    with open(path, "w", newline="", encoding="utf-8") as f:
        w = csv.writer(f)
        w.writerow(headers)
        w.writerows(rows)

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--host", default="localhost")
    ap.add_argument("--port", type=int, default=5432)
    ap.add_argument("--db",   default="examen_sql")
    ap.add_argument("--user", default="daniel")
    ap.add_argument("--password", default="datascientest")
    ap.add_argument("--csv-dir", default=None, help="Dossier où écrire Q1.csv, Q2.csv, ...")
    args = ap.parse_args()

    conn = psycopg2.connect(host=args.host, port=args.port, dbname=args.db,
                            user=args.user, password=args.password)
    try:
        with conn, conn.cursor() as cur:
            for qname, sql in REQUEST.items():
                headers, rows = run_request(cur, sql)
                print_table(qname, headers, rows)
                if args.csv_dir:
                    write_csv(f"{args.csv_dir}/{qname}.csv", headers, rows)
    finally:
        conn.close()

if __name__ == "__main__":
    main()
