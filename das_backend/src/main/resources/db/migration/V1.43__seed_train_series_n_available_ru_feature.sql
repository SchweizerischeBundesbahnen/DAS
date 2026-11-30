-- Fix sequence to be above the max existing ID, preventing duplicate key errors.
SELECT setval('ru_feature_id_seq', (SELECT COALESCE(MAX(id), 0) FROM ru_feature));

-- Initially the trainSeries N are only shown for SBBP (1285), SOB (9058) and BLSP (1163).
INSERT INTO ru_feature(id, company_code, key_value, enabled, last_modified_at, last_modified_by)
VALUES (nextval('ru_feature_id_seq'), '1285', 'TRAIN_SERIES_N_AVAILABLE', TRUE,
        CURRENT_TIMESTAMP, 'das@sbb.ch'),
       (nextval('ru_feature_id_seq'), '9058', 'TRAIN_SERIES_N_AVAILABLE', TRUE,
        CURRENT_TIMESTAMP, 'das@sbb.ch'),
       (nextval('ru_feature_id_seq'), '1163', 'TRAIN_SERIES_N_AVAILABLE', TRUE,
        CURRENT_TIMESTAMP, 'das@sbb.ch')
ON CONFLICT ON CONSTRAINT ru_feature_company_code_key_value_unique DO NOTHING;