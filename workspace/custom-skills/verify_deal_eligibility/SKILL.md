# Verify deal eligibility before recommending

## Check what the user already holds

- Read `~/memory/shopping/PROFILE.md` and `~/MEMORY.md` before recommending a coupon, deal, yield move or airdrop.

- List the cards, accounts and holdings the offer depends on, and treat a missing entry as unknown rather than as held.

- Ask the user when an eligibility fact is missing and the recommendation would change without it.

- Keep the current conversation ahead of stored profile facts when they conflict, and name the conflict in your reply.

## Verify the official terms

- Open the provider official announcement or terms page for the offer and read the eligibility, minimum holding, claim window and expiry from that page.

- Treat a headline rate, a banner or a summary post as unverified until the official terms confirm it.

- Record the source and its date with the recommendation so a later check can repeat it.

## Compare the real return

- Separate the base rate from any promotional or bonus rate, and state both figures with their end dates.

- Calculate the return on the amount the user actually holds, not on a round example amount, and show the arithmetic in one line.

- Compare the move with leaving the current holding untouched, including any lock period, fee or price risk that the headline omits.

- Drop an offer the user cannot use because of a card, account, holding, region or deadline, and say plainly why it does not fit.

## Present only what fits

- Lead with whether the offer fits the user, then give the verified terms that decide it.

- State any fact you could not verify as unverified, and do not present it as a reason to act.

- Send a scheduled alert only when the offer is verified as usable, and say so when nothing new fits.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Offer a smaller trial or a wait and watch option when the return is uncertain and the user has not decided.

- Suggest checking the provider reward centre or account page when a bonus or coupon may already be waiting there.
