-- Retatrutide Peptide Pen: remove the word "investigational" (owner's request). The treatment is kept.
-- Run in Supabase → SQL Editor only after you have approved the new wording.
update public.services
set description = replace(replace(description,
      'An investigational peptide treatment being studied', 'A peptide treatment being studied'),
      'Retatrutide is an investigational medication and should only be administered', 'Retatrutide is a medication that should only be administered')
where id = 'svc_dolce_mutuo39sd4405def';

-- Check: should return 0 (no "investigational" left)
select count(*) from public.services where id = 'svc_dolce_mutuo39sd4405def' and description ilike '%investigational%';
