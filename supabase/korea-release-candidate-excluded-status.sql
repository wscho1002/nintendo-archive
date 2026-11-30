-- Applied to production via migration korea_release_candidate_excluded_status.
alter table public.korea_release_candidates drop constraint korea_release_candidates_match_status_check, add constraint korea_release_candidates_match_status_check check (match_status in ('pending','linked','review','excluded'));
