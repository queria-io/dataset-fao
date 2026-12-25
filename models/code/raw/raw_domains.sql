select unnest(from_json(content, '[{"DatasetCode": "VARCHAR", "DatasetName": "VARCHAR", "DateUpdate": "VARCHAR"}]'), recursive := true) from read_text('data/domains.json')
