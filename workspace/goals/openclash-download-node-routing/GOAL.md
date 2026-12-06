# OpenClash Download node routing

Goal ID: goal_52405a516903
Goal slug: openclash-download-node-routing

## Description
The GLaDOS Download group's three nodes still use retired endpoints, so download domains routed through them fail. A temporary custom rule sends release-assets.githubusercontent.com via Default Proxy; other affected domains need the same reroute until GLaDOS supplies new-format Download nodes, after which the temporary rules should be removed.
