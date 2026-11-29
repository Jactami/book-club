--
-- https://supabase.com/docs/guides/auth/managing-user-data
--
CREATE TABLE public.profiles(
    id uuid PRIMARY KEY REFERENCES auth.users ON DELETE CASCADE,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone,
    first_name text CHECK (length(trim(first_name)) > 0),
    last_name text CHECK (length(trim(last_name)) > 0)
);

-- Moddatetime trigger
CREATE TRIGGER handle_updated_at_profiles
    BEFORE UPDATE ON public.profiles
    FOR EACH ROW
    EXECUTE FUNCTION extensions.moddatetime('updated_at');

-- Insert a new row every time a user is created
CREATE FUNCTION public.handle_new_user()
    RETURNS TRIGGER
    LANGUAGE plpgsql
    SECURITY DEFINER
    SET search_path = ''
    AS $$
BEGIN
    INSERT INTO public.profiles(id, first_name, last_name)
        VALUES(NEW.id, NEW.raw_user_meta_data ->> 'first_name', NEW.raw_user_meta_data ->> 'last_name');
    RETURN new;
END;
$$;

REVOKE EXECUTE ON FUNCTION public.handle_new_user() FROM PUBLIC, anon, authenticated;

-- Trigger the function every time a user is created
CREATE TRIGGER on_auth_user_created
    AFTER INSERT ON auth.users
    FOR EACH ROW
    EXECUTE PROCEDURE public.handle_new_user();

-- RLS
-- Users can read profiles, but only modify their own profile for now
ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;

REVOKE ALL ON TABLE public.profiles FROM anon, authenticated;

GRANT SELECT, UPDATE, DELETE ON TABLE public.profiles TO authenticated;

CREATE POLICY "profiles.select" ON public.profiles
    FOR SELECT TO authenticated
    USING (TRUE);

CREATE POLICY "profiles.update" ON public.profiles
    FOR UPDATE TO authenticated
    USING ((
        SELECT
            auth.uid()) = id);

CREATE POLICY "profiles.delete" ON public.profiles
    FOR DELETE TO authenticated
    USING ((
        SELECT
            auth.uid()) = id);

