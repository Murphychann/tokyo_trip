create table items(trip_key text not null check(length(trip_key)>=32), id text not null, kind text not null,
 data jsonb not null, version int not null default 1, deleted boolean not null default false, updated_by text,
 primary key(trip_key,id));
create table history(id bigserial primary key, trip_key text, who text, title text, action text, before jsonb, at timestamptz default now());
create function req_key() returns text language sql stable as
 $$ select current_setting('request.headers',true)::json->>'x-trip-key' $$;
create function log_item() returns trigger language plpgsql security definer set search_path=public as $$
begin
 if tg_op='INSERT' and new.updated_by is null then return new; end if;
 insert into history(trip_key,who,title,action,before) values(new.trip_key,new.updated_by,new.data->>'title',
  case when new.deleted then '削除' when tg_op='INSERT' then '追加' else '編集' end,
  case when tg_op='UPDATE' then old.data end);
 return new;
end $$;
create trigger items_log after insert or update on items for each row execute function log_item();
alter table items enable row level security;
alter table history enable row level security;
create policy items_key on items for all to anon using(trip_key=req_key()) with check(trip_key=req_key());
create policy history_key on history for select to anon using(trip_key=req_key());
grant select,insert,update on items to anon;
grant select on history to anon;
