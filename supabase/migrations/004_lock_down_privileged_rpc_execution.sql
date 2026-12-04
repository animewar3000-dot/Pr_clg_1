-- Restrict privileged campus SECURITY DEFINER RPCs to authenticated callers.
-- Internal trigger helpers remain server-side only.

REVOKE ALL ON FUNCTION public.approve_campus_user(uuid) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.approve_campus_user(uuid) TO authenticated;

REVOKE ALL ON FUNCTION public.claim_lost_found_item(uuid, text) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.claim_lost_found_item(uuid, text) TO authenticated;

REVOKE ALL ON FUNCTION public.create_campus_room(text, text, text, text) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.create_campus_room(text, text, text, text) TO authenticated;

REVOKE ALL ON FUNCTION public.create_direct_conversation(uuid) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.create_direct_conversation(uuid) TO authenticated;

REVOKE ALL ON FUNCTION public.grade_campus_submission(uuid, numeric, text) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.grade_campus_submission(uuid, numeric, text) TO authenticated;

REVOKE ALL ON FUNCTION public.list_my_conversations() FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.list_my_conversations() TO authenticated;

REVOKE ALL ON FUNCTION public.list_my_item_claims() FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.list_my_item_claims() TO authenticated;

REVOKE ALL ON FUNCTION public.list_pending_campus_users() FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.list_pending_campus_users() TO authenticated;

REVOKE ALL ON FUNCTION public.register_for_campus_event(uuid) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.register_for_campus_event(uuid) TO authenticated;

REVOKE ALL ON FUNCTION public.review_item_claim(uuid, text) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.review_item_claim(uuid, text) TO authenticated;

REVOKE ALL ON FUNCTION public.search_campus_directory(text) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.search_campus_directory(text) TO authenticated;

REVOKE ALL ON FUNCTION public.submit_campus_assignment(uuid, text) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.submit_campus_assignment(uuid, text) TO authenticated;

-- These helpers are invoked by database triggers, not through the Data API.
REVOKE ALL ON FUNCTION public.generate_campus_id(uuid) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.seed_college_ticket_categories() FROM PUBLIC, anon, authenticated;

-- The ID generator is SECURITY DEFINER and must not inherit a caller-controlled path.
ALTER FUNCTION public.generate_campus_id(uuid) SET search_path = public, pg_temp;
ALTER FUNCTION public.assign_campus_id() SET search_path = public, pg_temp;
