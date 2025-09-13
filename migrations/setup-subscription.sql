DROP SUBSCRIPTION IF EXISTS sub_test1;

CREATE SUBSCRIPTION sub_test1
CONNECTION 'host=placeholder_hostname port=5432 dbname=postgres user=postgres password=postgres' 
PUBLICATION test1_pub;

-- Example connection string for publisher postgres-service:
-- CONNECTION 'host=postgres-service.postgres-databases.svc.cluster.local port=5432 dbname=aa user=postgres password=postgres'
