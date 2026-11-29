CREATE TABLE public.books(
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone,
    title text NOT NULL CHECK (length(trim(title)) > 0),
    authors text[] NOT NULL CHECK (array_length(authors, 1) > 0),
    isbn_10 varchar(10) UNIQUE,
    isbn_13 varchar(13) UNIQUE,
    page_count integer,
    publication_year integer,
    cover_url text,
    open_library_key text UNIQUE,
    google_books_key text UNIQUE
);

-- Moddatetime trigger
CREATE TRIGGER handle_updated_at_books
    BEFORE UPDATE ON public.books
    FOR EACH ROW
    EXECUTE FUNCTION extensions.moddatetime(updated_at);

-- RLS
-- Users can insert and select books, but cannot update or delete them for now
ALTER TABLE public.books ENABLE ROW LEVEL SECURITY;

REVOKE ALL ON TABLE public.books FROM anon, authenticated;

GRANT SELECT, INSERT ON TABLE public.books TO authenticated;

CREATE POLICY "books.select" ON public.books
    FOR SELECT TO authenticated
    USING (TRUE);

CREATE POLICY "books.insert" ON public.books
    FOR INSERT TO authenticated
    WITH CHECK (TRUE);

