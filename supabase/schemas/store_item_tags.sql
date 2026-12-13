create table public.store_item_tags (
  household_id uuid not null references public.households (id) on delete cascade,
  store_id uuid not null references public.stores (id) on delete cascade,
  item_id uuid not null references public.items (id) on delete cascade,
  primary key (household_id, store_id, item_id)
);

alter table public.store_item_tags
  enable row level security;

create policy "User's own store item tags"
on public.store_item_tags
as permissive
for all
to public
using (private.is_member(household_id))
with check (private.is_member(household_id));

grant select, insert, update, delete on table public.store_item_tags to authenticated;
