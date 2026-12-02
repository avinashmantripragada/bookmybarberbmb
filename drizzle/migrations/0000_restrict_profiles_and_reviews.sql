DROP POLICY IF EXISTS "Profiles are viewable by everyone" ON public.profiles;

CREATE POLICY "Users can view own profile" ON public.profiles
FOR SELECT TO authenticated USING (auth.uid() = user_id);

CREATE POLICY "Professionals can view their customers profiles" ON public.profiles
FOR SELECT TO authenticated USING (
  EXISTS (
    SELECT 1 FROM public.appointments a
    JOIN public.barbers b ON b.id = a.barber_id
    LEFT JOIN public.shops s ON s.id = b.shop_id
    WHERE a.customer_id = profiles.user_id
      AND (b.user_id = auth.uid() OR s.owner_id = auth.uid())
  )
);

CREATE OR REPLACE FUNCTION public.get_reviewer_names(_user_ids uuid[])
RETURNS TABLE(user_id uuid, name text)
LANGUAGE sql STABLE SECURITY DEFINER SET search_path = public
AS $$
  SELECT p.user_id, p.name FROM public.profiles p
  WHERE p.user_id = ANY(_user_ids)
    AND EXISTS (SELECT 1 FROM public.reviews r WHERE r.customer_id = p.user_id);
$$;

GRANT EXECUTE ON FUNCTION public.get_reviewer_names(uuid[]) TO anon, authenticated;

DROP POLICY IF EXISTS "Reviews are viewable by everyone" ON public.reviews;
CREATE POLICY "Published reviews are public" ON public.reviews
FOR SELECT TO anon, authenticated USING (barber_id IS NOT NULL);