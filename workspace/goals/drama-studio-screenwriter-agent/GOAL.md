# Drama-studio screenwriter Agent

Goal ID: goal_32e81a44481b
Goal slug: drama-studio-screenwriter-agent

## Description
Moon wants a general screenwriter Agent inside drama-studio chat that researches, enriches background, gathers materials, and generates and edits final scripts, with proposals rendered as question boxes confirmed by sending a message. v1 migrates existing conversation-document features without web research, using one agent loop, project-type-matched outline and script skills, six tools including read_document, read_file, update_brief, and adopt_script, and history attachmentIds; video keyframes, audio transcription, and web research are v2, while the old pipeline and confirm/reject are marked deprecated rather than deleted. Work is sequential — P0 first, then the agent — with an OSS diagnostic sink for the k8s test environment, and dispatch waits for Moon's 开工 via the now-verified ACP channel after re-baselining P0.
