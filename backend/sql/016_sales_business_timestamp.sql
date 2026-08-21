-- Business timestamp for sales records.
-- sold_at means when the sale actually happened.
-- created_at remains the audit timestamp for when the record was entered.

alter table if exists frostflow_data.sales
  add column if not exists sold_at timestamptz;

update frostflow_data.sales
set sold_at = coalesce(sold_at, created_at, now())
where sold_at is null;

alter table if exists frostflow_data.sales
  alter column sold_at set default now();

alter table if exists frostflow_data.sales
  alter column sold_at set not null;

create index if not exists sales_org_sold_at_idx
on frostflow_data.sales (organization_id, sold_at desc);
