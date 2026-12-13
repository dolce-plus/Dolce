-- Dolce+ (13 Dec 2026): new description for "Retatrutide Peptide Pen".
-- Replaces everything BEFORE the "Good to Know" section with the owner's new text.
-- The existing "Good to Know" section is kept exactly as it is in the database.
-- Only the description changes: no price, package, tag or chatbot change.
-- Run once in Supabase → SQL Editor. Safe to run again (same result).
update public.services
   set description =
$new$Retatrutide – Advanced Weight Management & Metabolic Support
Retatrutide is a triple-action peptide designed to target three key hormonal receptors (GLP-1, GIP and glucagon) involved in appetite regulation, energy expenditure and metabolic function.

Potential benefits observed in clinical research:
• Significant weight reduction
• Reduced appetite and food cravings
• Improved blood sugar regulation
• Reduced body fat and liver fat
• Improved insulin sensitivity
• Improved metabolic health
• Increased feelings of fullness

Retatrutide offers a promising approach to weight management by targeting multiple metabolic pathways simultaneously.$new$
       || E'\n\n' || substring(description from position('good to know' in lower(description)))
 where id = 'svc_dolce_mutuo39sd4405def'
   and position('good to know' in lower(description)) > 0;

-- Check: one row. The text should start with "Retatrutide – Advanced Weight Management"
-- and end with the "Good to Know" section.
select name, description from public.services where id = 'svc_dolce_mutuo39sd4405def';
