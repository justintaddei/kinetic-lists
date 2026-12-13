-- Local development account only. Do not use these credentials in a hosted project.
insert into auth.users (
  instance_id,
  id,
  aud,
  role,
  email,
  encrypted_password,
  email_confirmed_at,
  confirmation_token,
  recovery_token,
  email_change,
  email_change_token_new,
  raw_app_meta_data,
  raw_user_meta_data,
  created_at,
  updated_at,
  is_super_admin,
  is_anonymous
)
values
  (
    '00000000-0000-0000-0000-000000000000',
    '00000000-0000-4000-8000-000000000001',
    'authenticated',
    'authenticated',
    'justin@example.com',
    extensions.crypt('password', extensions.gen_salt('bf')),
    now(),
    '',
    '',
    '',
    '',
    '{"provider":"email","providers":["email"]}',
    '{"name":"Justin Taddei"}',
    now(),
    now(),
    false,
    false
  )
on conflict do nothing;

insert into auth.identities (provider_id, user_id, identity_data, provider, created_at, updated_at)
values
  (
    '00000000-0000-4000-8000-000000000001',
    '00000000-0000-4000-8000-000000000001',
    '{"sub":"00000000-0000-4000-8000-000000000001","email":"justin@example.com","email_verified":true}',
    'email',
    now(),
    now()
  )
on conflict do nothing;

insert into auth.users (
  instance_id,
  id,
  aud,
  role,
  email,
  encrypted_password,
  email_confirmed_at,
  confirmation_token,
  recovery_token,
  email_change,
  email_change_token_new,
  raw_app_meta_data,
  raw_user_meta_data,
  created_at,
  updated_at,
  is_super_admin,
  is_anonymous
)
values
  (
    '00000000-0000-0000-0000-000000000000',
    '00000000-0000-4000-8000-000000000002',
    'authenticated',
    'authenticated',
    'alex@example.com',
    extensions.crypt('password', extensions.gen_salt('bf')),
    now(),
    '',
    '',
    '',
    '',
    '{"provider":"email","providers":["email"]}',
    '{"name":"Alex Morgan"}',
    now(),
    now(),
    false,
    false
  )
on conflict do nothing;

insert into auth.identities (provider_id, user_id, identity_data, provider, created_at, updated_at)
values
  (
    '00000000-0000-4000-8000-000000000002',
    '00000000-0000-4000-8000-000000000002',
    '{"sub":"00000000-0000-4000-8000-000000000002","email":"alex@example.com","email_verified":true}',
    'email',
    now(),
    now()
  )
on conflict do nothing;

do $$
declare
  v_alex_household uuid;
  v_justin_household uuid;
begin
  select household_id
  into v_alex_household
  from public.household_members
  where user_id = '00000000-0000-4000-8000-000000000002';

  select household_id
  into v_justin_household
  from public.household_members
  where user_id = '00000000-0000-4000-8000-000000000001';

  update public.household_members
  set household_id = v_justin_household
  where user_id = '00000000-0000-4000-8000-000000000002';

  if v_alex_household <> v_justin_household then
    delete from public.households
    where id = v_alex_household
      and not exists (
        select 1
        from public.household_members
        where household_id = v_alex_household
      );
  end if;
end;
$$;

insert into auth.users (
  instance_id,
  id,
  aud,
  role,
  email,
  encrypted_password,
  email_confirmed_at,
  confirmation_token,
  recovery_token,
  email_change,
  email_change_token_new,
  raw_app_meta_data,
  raw_user_meta_data,
  created_at,
  updated_at,
  is_super_admin,
  is_anonymous
)
values
  (
    '00000000-0000-0000-0000-000000000000',
    '00000000-0000-4000-8000-000000000003',
    'authenticated',
    'authenticated',
    'riley@example.com',
    extensions.crypt('password', extensions.gen_salt('bf')),
    now(),
    '',
    '',
    '',
    '',
    '{"provider":"email","providers":["email"]}',
    '{"name":"Riley Chen"}',
    now(),
    now(),
    false,
    false
  )
on conflict do nothing;

insert into auth.identities (provider_id, user_id, identity_data, provider, created_at, updated_at)
values
  (
    '00000000-0000-4000-8000-000000000003',
    '00000000-0000-4000-8000-000000000003',
    '{"sub":"00000000-0000-4000-8000-000000000003","email":"riley@example.com","email_verified":true}',
    'email',
    now(),
    now()
  )
on conflict do nothing;

update public.households
set name = 'Chen Household'
where
  id =
  (
    select
      household_id
    from
      public.household_members
    where
      user_id = '00000000-0000-4000-8000-000000000003'
  );

update public.households
set name = 'Morgan Household'
where
  id =
  (
    select
      household_id
    from
      public.household_members
    where
      user_id = '00000000-0000-4000-8000-000000000001'
  );

insert into public.lists (id, household_id, name)
values
  (
    '00000000-0000-4000-8000-000000000010',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    'Weekly groceries'
  )
on conflict do nothing;

insert into public.lists (id, household_id, name)
values
  (
    '00000000-0000-4000-8000-000000000011',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    'Weekend brunch'
  ),
  (
    '00000000-0000-4000-8000-000000000012',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    'Meal prep'
  ),
  (
    '00000000-0000-4000-8000-000000000013',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    'Home supplies'
  )
on conflict do nothing;

insert into public.items (id, household_id, name)
values
  (
    '00000000-0000-4000-8000-000000000101',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    'Milk'
  ),
  (
    '00000000-0000-4000-8000-000000000102',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    'Eggs'
  ),
  (
    '00000000-0000-4000-8000-000000000103',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    'Sourdough bread'
  ),
  (
    '00000000-0000-4000-8000-000000000104',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    'Bananas'
  ),
  (
    '00000000-0000-4000-8000-000000000105',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    'Baby spinach'
  ),
  (
    '00000000-0000-4000-8000-000000000106',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    'Coffee'
  ),
  (
    '00000000-0000-4000-8000-000000000107',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    'Greek yogurt'
  ),
  (
    '00000000-0000-4000-8000-000000000108',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    'Strawberries'
  ),
  (
    '00000000-0000-4000-8000-000000000109',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    'Maple syrup'
  ),
  (
    '00000000-0000-4000-8000-000000000110',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    'Chicken breast'
  ),
  (
    '00000000-0000-4000-8000-000000000111',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    'Brown rice'
  ),
  (
    '00000000-0000-4000-8000-000000000112',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    'Broccoli'
  ),
  (
    '00000000-0000-4000-8000-000000000113',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    'Dish soap'
  ),
  (
    '00000000-0000-4000-8000-000000000114',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    'Paper towels'
  ),
  (
    '00000000-0000-4000-8000-000000000115',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    'Laundry detergent'
  ),
  (
    '00000000-0000-4000-8000-000000000116',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    'Parmesan'
  ),
  (
    '00000000-0000-4000-8000-000000000117',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    'Pasta'
  ),
  (
    '00000000-0000-4000-8000-000000000118',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    'Tomatoes'
  )
on conflict do nothing;

update public.items set status = 'collected' where id = '00000000-0000-4000-8000-000000000109';

update public.items set status = 'not-needed' where id = '00000000-0000-4000-8000-000000000112';

insert into public.list_items (id, household_id, item_id, list_id)
values
  (
    '00000000-0000-4000-8000-000000000201',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    '00000000-0000-4000-8000-000000000101',
    '00000000-0000-4000-8000-000000000010'
  ),
  (
    '00000000-0000-4000-8000-000000000202',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    '00000000-0000-4000-8000-000000000102',
    '00000000-0000-4000-8000-000000000010'
  ),
  (
    '00000000-0000-4000-8000-000000000203',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    '00000000-0000-4000-8000-000000000103',
    '00000000-0000-4000-8000-000000000010'
  ),
  (
    '00000000-0000-4000-8000-000000000204',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    '00000000-0000-4000-8000-000000000104',
    '00000000-0000-4000-8000-000000000010'
  ),
  (
    '00000000-0000-4000-8000-000000000205',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    '00000000-0000-4000-8000-000000000105',
    '00000000-0000-4000-8000-000000000010'
  ),
  (
    '00000000-0000-4000-8000-000000000206',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    '00000000-0000-4000-8000-000000000106',
    '00000000-0000-4000-8000-000000000010'
  ),
  (
    '00000000-0000-4000-8000-000000000207',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    '00000000-0000-4000-8000-000000000107',
    '00000000-0000-4000-8000-000000000011'
  ),
  (
    '00000000-0000-4000-8000-000000000208',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    '00000000-0000-4000-8000-000000000108',
    '00000000-0000-4000-8000-000000000011'
  ),
  (
    '00000000-0000-4000-8000-000000000209',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    '00000000-0000-4000-8000-000000000109',
    '00000000-0000-4000-8000-000000000011'
  ),
  (
    '00000000-0000-4000-8000-000000000210',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    '00000000-0000-4000-8000-000000000110',
    '00000000-0000-4000-8000-000000000012'
  ),
  (
    '00000000-0000-4000-8000-000000000211',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    '00000000-0000-4000-8000-000000000111',
    '00000000-0000-4000-8000-000000000012'
  ),
  (
    '00000000-0000-4000-8000-000000000212',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    '00000000-0000-4000-8000-000000000112',
    '00000000-0000-4000-8000-000000000012'
  ),
  (
    '00000000-0000-4000-8000-000000000213',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    '00000000-0000-4000-8000-000000000113',
    '00000000-0000-4000-8000-000000000013'
  ),
  (
    '00000000-0000-4000-8000-000000000214',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    '00000000-0000-4000-8000-000000000114',
    '00000000-0000-4000-8000-000000000013'
  ),
  (
    '00000000-0000-4000-8000-000000000215',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    '00000000-0000-4000-8000-000000000115',
    '00000000-0000-4000-8000-000000000013'
  ),
  (
    '00000000-0000-4000-8000-000000000216',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    '00000000-0000-4000-8000-000000000116',
    '00000000-0000-4000-8000-000000000010'
  ),
  (
    '00000000-0000-4000-8000-000000000217',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    '00000000-0000-4000-8000-000000000117',
    '00000000-0000-4000-8000-000000000010'
  ),
  (
    '00000000-0000-4000-8000-000000000218',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    '00000000-0000-4000-8000-000000000118',
    '00000000-0000-4000-8000-000000000010'
  )
on conflict do nothing;

insert into public.stores (id, household_id, name)
values
  (
    '00000000-0000-4000-8000-000000000301',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    'Neighborhood Market'
  ),
  (
    '00000000-0000-4000-8000-000000000302',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    'Greenway Produce'
  ),
  (
    '00000000-0000-4000-8000-000000000303',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    'King Soopers - 1842 N College Ave'
  ),
  (
    '00000000-0000-4000-8000-000000000304',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    'Walmart - 1250 E Magnolia St'
  ),
  (
    '00000000-0000-4000-8000-000000000305',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    'Target - 105 W Troutman Pkwy'
  )
on conflict do nothing;

insert into public.locations (id, household_id, store_id, location)
values
  (
    '00000000-0000-4000-8000-000000000601',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    '00000000-0000-4000-8000-000000000303',
    'SRID=4326;POINT(-105.0733893 40.6118347)'::extensions.geography
  ),
  (
    '00000000-0000-4000-8000-000000000602',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    '00000000-0000-4000-8000-000000000304',
    'SRID=4326;POINT(-105.0547851 40.5862026)'::extensions.geography
  ),
  (
    '00000000-0000-4000-8000-000000000603',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    '00000000-0000-4000-8000-000000000305',
    'SRID=4326;POINT(-105.0784363 40.5268989)'::extensions.geography
  )
on conflict do nothing;

insert into public.store_item_tags (household_id, store_id, item_id)
select
  household.household_id,
  tags.store_id,
  tags.item_id
from
  (
    select
      household_id
    from
      public.household_members
    where
      user_id = '00000000-0000-4000-8000-000000000001'
  )
  as household
  inner join
    (
      values
        (
          cast('00000000-0000-4000-8000-000000000301' as uuid),
          cast('00000000-0000-4000-8000-000000000101' as uuid)
        ),
        (
          cast('00000000-0000-4000-8000-000000000301' as uuid),
          cast('00000000-0000-4000-8000-000000000102' as uuid)
        ),
        (
          cast('00000000-0000-4000-8000-000000000301' as uuid),
          cast('00000000-0000-4000-8000-000000000103' as uuid)
        ),
        (
          cast('00000000-0000-4000-8000-000000000301' as uuid),
          cast('00000000-0000-4000-8000-000000000106' as uuid)
        ),
        (
          cast('00000000-0000-4000-8000-000000000301' as uuid),
          cast('00000000-0000-4000-8000-000000000107' as uuid)
        ),
        (
          cast('00000000-0000-4000-8000-000000000301' as uuid),
          cast('00000000-0000-4000-8000-000000000109' as uuid)
        ),
        (
          cast('00000000-0000-4000-8000-000000000301' as uuid),
          cast('00000000-0000-4000-8000-000000000110' as uuid)
        ),
        (
          cast('00000000-0000-4000-8000-000000000301' as uuid),
          cast('00000000-0000-4000-8000-000000000111' as uuid)
        ),
        (
          cast('00000000-0000-4000-8000-000000000301' as uuid),
          cast('00000000-0000-4000-8000-000000000113' as uuid)
        ),
        (
          cast('00000000-0000-4000-8000-000000000301' as uuid),
          cast('00000000-0000-4000-8000-000000000114' as uuid)
        ),
        (
          cast('00000000-0000-4000-8000-000000000301' as uuid),
          cast('00000000-0000-4000-8000-000000000115' as uuid)
        ),
        (
          cast('00000000-0000-4000-8000-000000000301' as uuid),
          cast('00000000-0000-4000-8000-000000000116' as uuid)
        ),
        (
          cast('00000000-0000-4000-8000-000000000301' as uuid),
          cast('00000000-0000-4000-8000-000000000117' as uuid)
        ),
        (
          cast('00000000-0000-4000-8000-000000000302' as uuid),
          cast('00000000-0000-4000-8000-000000000104' as uuid)
        ),
        (
          cast('00000000-0000-4000-8000-000000000302' as uuid),
          cast('00000000-0000-4000-8000-000000000105' as uuid)
        ),
        (
          cast('00000000-0000-4000-8000-000000000302' as uuid),
          cast('00000000-0000-4000-8000-000000000108' as uuid)
        ),
        (
          cast('00000000-0000-4000-8000-000000000302' as uuid),
          cast('00000000-0000-4000-8000-000000000112' as uuid)
        ),
        (
          cast('00000000-0000-4000-8000-000000000302' as uuid),
          cast('00000000-0000-4000-8000-000000000118' as uuid)
        )
    )
    as tags (store_id, item_id)
  on true
on conflict do nothing;

insert into public.store_item_tags (household_id, store_id, item_id)
select
  household.household_id,
  stores.store_id,
  items.item_id
from
  (
    select
      household_id
    from
      public.household_members
    where
      user_id = '00000000-0000-4000-8000-000000000001'
  )
  as household
  cross join
    (
      values
        (cast('00000000-0000-4000-8000-000000000303' as uuid)),
        (cast('00000000-0000-4000-8000-000000000304' as uuid)),
        (cast('00000000-0000-4000-8000-000000000305' as uuid))
    )
    as stores (store_id)
  cross join
    (
      values
        (cast('00000000-0000-4000-8000-000000000101' as uuid)),
        (cast('00000000-0000-4000-8000-000000000102' as uuid)),
        (cast('00000000-0000-4000-8000-000000000103' as uuid)),
        (cast('00000000-0000-4000-8000-000000000104' as uuid)),
        (cast('00000000-0000-4000-8000-000000000105' as uuid)),
        (cast('00000000-0000-4000-8000-000000000106' as uuid)),
        (cast('00000000-0000-4000-8000-000000000107' as uuid)),
        (cast('00000000-0000-4000-8000-000000000108' as uuid)),
        (cast('00000000-0000-4000-8000-000000000109' as uuid)),
        (cast('00000000-0000-4000-8000-000000000110' as uuid)),
        (cast('00000000-0000-4000-8000-000000000111' as uuid)),
        (cast('00000000-0000-4000-8000-000000000112' as uuid)),
        (cast('00000000-0000-4000-8000-000000000113' as uuid)),
        (cast('00000000-0000-4000-8000-000000000114' as uuid)),
        (cast('00000000-0000-4000-8000-000000000115' as uuid)),
        (cast('00000000-0000-4000-8000-000000000116' as uuid)),
        (cast('00000000-0000-4000-8000-000000000117' as uuid)),
        (cast('00000000-0000-4000-8000-000000000118' as uuid))
    )
    as items (item_id)
on conflict do nothing;

insert into public.baskets (id, household_id, store_id)
values
  (
    '00000000-0000-4000-8000-000000000401',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    '00000000-0000-4000-8000-000000000301'
  ),
  (
    '00000000-0000-4000-8000-000000000402',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    '00000000-0000-4000-8000-000000000302'
  )
on conflict do nothing;

insert into public.basket_items (id, household_id, item_id, basket_id, quantity)
values
  (
    '00000000-0000-4000-8000-000000000501',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    '00000000-0000-4000-8000-000000000101',
    '00000000-0000-4000-8000-000000000401',
    1
  ),
  (
    '00000000-0000-4000-8000-000000000502',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    '00000000-0000-4000-8000-000000000102',
    '00000000-0000-4000-8000-000000000401',
    1
  ),
  (
    '00000000-0000-4000-8000-000000000503',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    '00000000-0000-4000-8000-000000000104',
    '00000000-0000-4000-8000-000000000402',
    6
  ),
  (
    '00000000-0000-4000-8000-000000000504',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    '00000000-0000-4000-8000-000000000105',
    '00000000-0000-4000-8000-000000000402',
    2
  ),
  (
    '00000000-0000-4000-8000-000000000505',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    '00000000-0000-4000-8000-000000000108',
    '00000000-0000-4000-8000-000000000402',
    1
  ),
  (
    '00000000-0000-4000-8000-000000000506',
    (
      select
        household_id
      from
        public.household_members
      where
        user_id = '00000000-0000-4000-8000-000000000001'
    ),
    '00000000-0000-4000-8000-000000000118',
    '00000000-0000-4000-8000-000000000402',
    4
  )
on conflict do nothing;
