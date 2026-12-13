CREATE VIEW "public"."primary_list" WITH (security_invoker=true) AS  SELECT i.household_id,
    i.id AS item_id,
    i.name AS item_name,
    i.status AS item_status,
    b.id AS basket_id,
    bi.quantity,
    s.id AS store_id,
    s.name AS store_name
   FROM (((public.items i
     LEFT JOIN public.basket_items bi ON (((bi.item_id = i.id) AND (bi.household_id = i.household_id))))
     LEFT JOIN public.baskets b ON (((b.id = bi.basket_id) AND (b.household_id = i.household_id))))
     LEFT JOIN public.stores s ON (((s.id = b.store_id) AND (s.household_id = i.household_id))));

REVOKE ALL ON TABLE "public"."primary_list" FROM "anon";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."primary_list" TO "authenticated";

REVOKE ALL ON TABLE "public"."primary_list" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."primary_list" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."primary_list" TO "service_role";
