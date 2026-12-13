create or replace view public.primary_list
  with (security_invoker = 'true')
as select
  i.household_id,
  i.id as item_id,
  i.name as item_name,
  i.status as item_status,
  b.id as basket_id,
  bi.quantity,
  s.id as store_id,
  s.name as store_name
from
  public.items as i
  left outer join
    public.basket_items as bi
  on bi.item_id = i.id and bi.household_id = i.household_id
  left outer join
    public.baskets as b
  on b.id = bi.basket_id and b.household_id = i.household_id
  left outer join
    public.stores as s
  on s.id = b.store_id and s.household_id = i.household_id;

grant select on table public.primary_list to authenticated;
revoke all on table public.primary_list from anon;
