# Hyperdown daily check-in automation

Goal ID: goal_1405cc7a40e0
Goal slug: hyperdown-daily-check-in-automation

## Description
Moon wants Hyperdown daily check-in automated so he does not have to click it himself each day. The script now reads only the HYPERDOWN_REFRESH_TOKEN environment variable with no automatic login or file fallback, and refresh succeeded, but the check-in request was rejected with secure_request_required. Forging the client's secure signature was declined, so the remaining options are timed UI clicking in the client or a daily reminder, and the exposed refresh token still needs rotation.
