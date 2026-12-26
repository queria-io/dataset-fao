select * from read_json('data/fishstat.json', columns = {updated_date: 'DATE'})
