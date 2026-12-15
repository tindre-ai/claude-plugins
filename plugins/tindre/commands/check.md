---
description: Check a text or file against the organization's Standards in Tindre
argument-hint: "[text or file path]"
---

Check this against the organization's Standards in Tindre: $ARGUMENTS

If nothing is given above, check your latest draft in this conversation. If a file path is given, read the file and check its text.

1. Call Tindre's `standards_check` with the text as `text`, and a short `purpose`.
2. If the answer lists marks, show them at once: the quoted words and the Standard.
3. Call `standards_check_status` with the run_id until the state is completed. Show each finding as it arrives, with the Standard and section named and the person's words quoted. For a deviation, show the suggested text.
4. Call it a pass only when the state is completed and the verdict is «Følger standardene». Otherwise say what was found, or that the check is not finished.
5. Never send or publish anything. Offer to apply the suggested wording and check again.
