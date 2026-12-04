DROP POLICY IF EXISTS "Anyone can read site settings" ON public.site_settings;
CREATE POLICY "Public can read promo bar setting" ON public.site_settings FOR SELECT TO anon USING (key = 'promo_bar');
CREATE POLICY "Users read promo bar, admins read all settings" ON public.site_settings FOR SELECT TO authenticated USING (key = 'promo_bar' OR (select public.has_role((select auth.uid()), 'admin')));
DROP POLICY IF EXISTS "Ads are viewable by everyone" ON public.ads;
CREATE POLICY "Public can view active ads" ON public.ads FOR SELECT TO anon USING (active = true);
CREATE POLICY "Users view active ads, admins view all" ON public.ads FOR SELECT TO authenticated USING (active = true OR (select public.has_role((select auth.uid()), 'admin')));