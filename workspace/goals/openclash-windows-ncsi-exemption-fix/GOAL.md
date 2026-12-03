# OpenClash Windows NCSI exemption fix

Goal ID: goal_e7349a7acb0c
Goal slug: openclash-windows-ncsi-exemption-fix

## Description
The Windows taskbar shows no network because the two Fake-IP-Filter exemptions for Microsoft connectivity-check domains disappeared from the OpenClash override list, so Fake-IP intercepts them. The fix is to re-add the two lines and apply them, fix the *.msftconnecttest.co typo, and watch whether the next noon subscription update removes them again.
