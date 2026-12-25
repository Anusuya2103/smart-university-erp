-- Development-only demo credentials.
-- Passwords are intentionally seeded as BCrypt-compatible hashes.
-- Replace or disable these accounts before any real deployment.
INSERT INTO user_credentials VALUES (1,'CS001','$2b$12$wSkO4gG5EpIG7LSdYs/s1OvxFh2L9TRnRZnk9V.Vpug7E0BE.43uS','student',1001,1,SYSTIMESTAMP,SYSTIMESTAMP);
INSERT INTO user_credentials VALUES (2,'EMP201','$2b$12$GVzCAJCfxPkRRKYMjcDWj.votmQdxaf7YJeXe6n.GjNEmC0SafJom','faculty',201,1,SYSTIMESTAMP,SYSTIMESTAMP);
INSERT INTO user_credentials VALUES (3,'admin','$2b$12$SQVLcvGnSmSOyWs/NwnOIOtjZXsMyVZeoEehHWABq2Aodis/XQ5M2','admin',NULL,1,SYSTIMESTAMP,SYSTIMESTAMP);
INSERT INTO user_credentials VALUES (4,'principal','$2b$12$mtplcrD5BKNUysFsTwmNDOdodVH/xk4He1Tgh.7Q5t7KfjkiJsm6K','principal',NULL,1,SYSTIMESTAMP,SYSTIMESTAMP);
COMMIT;
