# Drama-studio image thumbnail preview

Goal ID: goal_1f754271e9dd
Goal slug: drama-studio-image-thumbnail-preview

## Description
Add width and height thumbnail parameters to drama-studio's image preview endpoint, following Workspace's approach with OSS image/resize processing. The shared hyperpaas-starter-storage bumps from 1.1.1 to 1.1.2-SNAPSHOT with a new ImageProcess type and downloadUri overload. Only the preview endpoint changes; upload responses stay unchanged, and the implementation plan is finalised in thumbnail-preview-plan.md.
