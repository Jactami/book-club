CREATE TABLE public.votes(
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone,
    proposal_id uuid NOT NULL REFERENCES public.proposals(id) ON DELETE CASCADE,
    user_id uuid NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
    points smallint NOT NULL CHECK (points BETWEEN 1 AND 3), -- TODO: point spectrum is fixed for the moment
    UNIQUE (user_id, proposal_id) -- Ensure that a user can only vote once for a proposal
);

-- Moddatetime trigger
CREATE TRIGGER handle_updated_at_votes
    BEFORE UPDATE ON public.votes
    FOR EACH ROW
    EXECUTE FUNCTION extensions.moddatetime(updated_at);

-- RLS
-- Users can insert and select votes, but can only modify own votes
ALTER TABLE public.votes ENABLE ROW LEVEL SECURITY;

REVOKE ALL ON TABLE public.votes FROM anon, authenticated;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.votes TO authenticated;

CREATE POLICY "votes.select" ON public.votes
    FOR SELECT TO authenticated
    USING ((
        SELECT
            auth.uid()) = user_id);

CREATE POLICY "votes.insert" ON public.votes
    FOR INSERT TO authenticated
    WITH CHECK (user_id =(
        SELECT
            auth.uid())
            -- User cannot vote for own proposal
            AND NOT EXISTS (
                SELECT
                    1
                FROM
                    public.proposals p
                WHERE
                    p.id = proposal_id
                    AND p.user_id =(
                        SELECT
                            auth.uid())));

CREATE POLICY "votes.update" ON public.votes
    FOR UPDATE TO authenticated
    USING (user_id =(
        SELECT
            auth.uid()))
        -- User cannot vote for own proposal
    WITH CHECK (user_id =(
        SELECT
            auth.uid())
            AND NOT EXISTS (
                SELECT
                    1
                FROM
                    public.proposals p
                WHERE
                    p.id = proposal_id
                    AND p.user_id =(
                        SELECT
                            auth.uid())));

CREATE POLICY "votes.delete" ON public.votes
    FOR DELETE TO authenticated
    USING ((
        SELECT
            auth.uid()) = user_id);

