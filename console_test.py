import psycopg2
import argparse

# Connect to pgdog
conn = psycopg2.connect(
    host='pgdog-service.postgres-databases.svc.cluster.local',
    port=5432,
    dbname='postgres',
    user='postgres',
    password='postgres'
)

cur = conn.cursor()

ddl = """
CREATE TABLE test_failure (
    id bigint PRIMARY KEY,
    name varchar(100),
    FOREIGN KEY (id) REFERENCES nonexistent_table(id)
);
"""

def with_rollback():
    try:
        cur.execute(ddl)
        conn.commit()  # DDL typically auto-commits, but safe to call
        print("DDL executed successfully")
    except Exception as e:
        print(f"DDL failed: {e}")
        conn.rollback()
    finally:
        cur.close()
        conn.close()

def without_rollback():
    try:
        cur.execute(ddl)
        conn.commit()  # DDL typically auto-commits, but safe to call
        print("DDL executed successfully")
    except Exception as e:
        print(f"DDL failed: {e}")
    finally:
        cur.close()
        conn.close()

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Test DDL execution with or without rollback.")
    parser.add_argument('--with-rollback', action='store_true', help='Run the test with rollback on failure.')
    parser.add_argument('--without-rollback', action='store_true', help='Run the test without rollback on failure.')
    args = parser.parse_args()
    
    if args.with_rollback:
        print("Running with rollback:")
        with_rollback()
    elif args.without_rollback:
        print("Running without rollback:")
        without_rollback()
    else:
        print("Please specify --with-rollback or --without-rollback")