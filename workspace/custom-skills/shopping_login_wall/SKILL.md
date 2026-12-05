# Shopping login walls

## Handle a retailer login wall

- Check an alternate retailer page yourself before telling the user it avoids login. Claim a store needs no login only after its page actually shows the price and stock you need.

- Send one secure login request that names the retailer and what the login unlocks, such as prices or stock. Do not send repeat login reminders while a task waits or times out, and do not ask again when a second retailer turns out to have the same wall.

- Mention the pending login again only when the user replies, asks for status, or asks to resume verification. Keep every other update about the shopping work itself.

## Keep working while login is pending

- Continue with every source you can already read instead of letting the login wait block the whole request. Build the candidate list from accessible pages while verification waits.

- Deliver a provisional candidate list promptly when prices or stock cannot be verified yet. Label it provisional, mark price and stock as unverified, and present any total only as a planning estimate rather than a retailer price.

- State the one verification step that remains after login, such as checking each pick price, stock and variant on the retailer page. Verify those details before calling any pick final.

- Close with the provisional list and one line on how to resume when the user does not log in. Leave the next move to the user instead of prompting again.

## Available connectors

- [Meta Catalog](/opt/hatch/connectors/meta_catalog_search/CONNECTOR.md) for product search with prices and variants when a retailer site is behind a login wall.

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Check the brand official store or another established retailer for the same item before asking the user to log in anywhere.

- Offer a price watch when the user can wait and verification is blocked today.
