-- +goose Up
--
-- Hackathon projects: ranmap, madfeed, politislop, blendeye, langpeanut, razeqa, scoutgraph
-- Screenshots for madfeed, langpeanut, scoutgraph, blendeye and razeqa are frames cropped from their demo videos.
--

--
-- Data for app: ranmap
--
INSERT INTO app_details (id, name, icon, is_private, header_image, trailer_url, description, demo_link, short_description, has_in_app_purchases) VALUES
('ranmap', 'Ranmap - One Map for the Whole Crew (Shipaton 2026)', '/ranmap/logo.png', FALSE, '/ranmap/03.jpg', 'https://www.youtube.com/watch?v=Buv2vJIRKiM', $md$# Ranmap

**Google Maps is single-player. Ranmap makes the whole crew one map.**

Ranmap is a social road-trip app. Start a trip with your group and everyone shows up live on one 3D map as their own vehicle, talking over push-to-talk voice, planning shared stops, splitting expenses and pinning photos to the route, while an AI assistant plans the trip for you.

Built for **Shipaton 2026** (Next Gen Award entry).

## What's in the app

- **Live 3D convoy map**: Mapbox Standard's extruded buildings, terrain and time-of-day lighting, with each teammate drawn as a 3D vehicle model (car, bike, scooter, SUV) rotated to their heading.
- **Live sync and tracking**: one websocket per device to a room server that relays positions between members. The server verifies the token and membership at join and stamps the sender, so a member can't forge another's position.
- **Voice and chat**: LiveKit voice rooms with push-to-talk and speaking indicators, plus realtime group text.
- **Shared trip toolkit**: reorderable stops with next-stop ETAs, weather en route, expenses with fuel-cost estimates, and a shared packing checklist.
- **AI trip assistant**: Gemini with Google Search grounding that can create trips, schedule them, invite friends and save places through tools.
- **Group convoy**: a persistent crew screen with SOS, "regroup here" with auto check-in, quick statuses and an SMS fallback.
- **Offline-first**: a persisted write queue with idempotent replay, plus downloadable map tiles.
- **Phones, photos, documents**: Twilio Verify phone OTP, photos pinned to the route, and a private document wallet.
$md$, 'https://ranmap.vercel.app', 'A social road-trip app where the whole crew shows up on one live 3D map with voice, shared stops, expenses and an AI trip planner.', FALSE);

INSERT INTO card_details (app_id, image, type, title, description) VALUES
('ranmap', '/ranmap/03.jpg', 'development + design', 'Ranmap - One Map for the Whole Crew', 'A social road-trip app where everyone in your group shows up live on one 3D map as their own vehicle, with push-to-talk voice, shared stops, expense splitting, photo pins and a Gemini-powered trip assistant.');

INSERT INTO card_tech (app_id, tech) VALUES
('ranmap', 'Flutter'), ('ranmap', 'Dart'), ('ranmap', 'Mapbox'), ('ranmap', 'Supabase'), ('ranmap', 'LiveKit'), ('ranmap', 'Gemini'), ('ranmap', 'RevenueCat'), ('ranmap', 'WebSockets');

INSERT INTO buttons_config (app_id, wishlist, share, demo) VALUES
('ranmap', FALSE, TRUE, TRUE);

INSERT INTO screenshots (app_id, url, display_order) VALUES
('ranmap', '/ranmap/03.jpg', 0), ('ranmap', '/ranmap/08.jpg', 1), ('ranmap', '/ranmap/21.jpg', 2), ('ranmap', '/ranmap/25.jpg', 3);

INSERT INTO tech_stack (app_id, technology) VALUES
('ranmap', 'Flutter'), ('ranmap', 'Dart'), ('ranmap', 'Mapbox'), ('ranmap', 'Supabase'), ('ranmap', 'LiveKit'), ('ranmap', 'Gemini'), ('ranmap', 'RevenueCat'), ('ranmap', 'Twilio Verify');

INSERT INTO store_links (app_id, platform, url) VALUES
('ranmap', 'github', 'https://github.com/HarmanPreet-Singh-XYT/ranmap'),
('ranmap', 'web', 'https://ranmap.vercel.app');

INSERT INTO support_info (app_id, email, website, phone) VALUES
('ranmap', 'harmanpreetsingh@programmer.net', 'https://devpost.com/software/ranmap-one-map-for-the-whole-crew', '');

INSERT INTO additional_info (app_id, release_date, category, size, developer, publisher, version) VALUES
('ranmap', '2026-10-01', 'Travel', '', 'Harmanpreet Singh', 'Harmanita', '');

INSERT INTO legal_links (app_id, privacy_policy, terms_of_service) VALUES
('ranmap', '', '');


--
-- Data for app: madfeed
--
INSERT INTO app_details (id, name, icon, is_private, header_image, trailer_url, description, demo_link, short_description, has_in_app_purchases) VALUES
('madfeed', 'madfeed - Conversations Become Requests', '', FALSE, '/madfeed/shot1.jpg', 'https://www.youtube.com/watch?v=us1S4VZNBGo', $md$# madfeed

**Customer conversations in. Cited, prioritised requests out. And the people who asked get told what happened.**

madfeed reads the conversations you already have (support chat, email, calls, tickets, survey answers) and turns them into requests where every request carries the customer's exact words, verifiable at the character offsets where they appear in the source. A statement the model cannot back with a verbatim quote is never stored. An answer either cites a stored quote or refuses to answer.

Most feedback tools summarise. madfeed keeps the receipt: if the quote does not match the source, the write fails.

## What it does

- **Intake**: paste a conversation, import CSV, upload calls, website chat widget, support email, public API.
- **Extraction**: the model proposes statements (need, bug, praise, question) with a quote; code rejects anything whose quote is not verbatim, checked twice plus a database trigger.
- **Review and requests**: a queue of proposals to accept, reject or merge; every request lists its evidence with the quote highlighted in context.
- **Impact and decisions**: value summed over distinct accounts, plus cited decision briefs that say what the evidence does not cover.
- **Research and surveys**: grounded Q&A that cites or refuses, timed transcripts, branching surveys.
- **Closing the loop**: draft replies from each person's own quotes, send, honour opt-outs, publish release notes.
- **Who else ships it**: asks Tavily which other products already ship a request, kept separate from customer evidence.

## How it works

Next.js client, a Go API and worker, Postgres 18 with row-level security and pgvector, a transactional River job queue, and one provider seam routing to Nebius Token Factory or any OpenAI-compatible model with fallbacks. Customer text is treated as hostile input.
$md$, 'https://madfeed.vercel.app', 'Turns customer conversations into cited, prioritised requests where every one carries the customer''s exact words and a check on who else already ships it.', FALSE);

INSERT INTO card_details (app_id, image, type, title, description) VALUES
('madfeed', '/madfeed/shot2.jpg', 'development + design', 'madfeed - Conversations Become Requests', 'Reads support chats, emails, calls and surveys and turns them into prioritised requests that each carry the customer''s verbatim, verifiable quote. No quote, no write. Answers either cite evidence or refuse.');

INSERT INTO card_tech (app_id, tech) VALUES
('madfeed', 'Go'), ('madfeed', 'Next.js'), ('madfeed', 'PostgreSQL'), ('madfeed', 'pgvector'), ('madfeed', 'River'), ('madfeed', 'Nebius'), ('madfeed', 'Tavily'), ('madfeed', 'OpenAPI');

INSERT INTO buttons_config (app_id, wishlist, share, demo) VALUES
('madfeed', FALSE, TRUE, TRUE);

INSERT INTO screenshots (app_id, url, display_order) VALUES
('madfeed', '/madfeed/shot1.jpg', 0), ('madfeed', '/madfeed/shot2.jpg', 1), ('madfeed', '/madfeed/shot3.jpg', 2), ('madfeed', '/madfeed/shot4.jpg', 3), ('madfeed', '/madfeed/shot5.jpg', 4), ('madfeed', '/madfeed/shot6.jpg', 5);

INSERT INTO tech_stack (app_id, technology) VALUES
('madfeed', 'Go'), ('madfeed', 'Next.js'), ('madfeed', 'PostgreSQL'), ('madfeed', 'Row-Level Security'), ('madfeed', 'pgvector'), ('madfeed', 'River'), ('madfeed', 'Nebius Token Factory'), ('madfeed', 'Tavily');

INSERT INTO store_links (app_id, platform, url) VALUES
('madfeed', 'github', 'https://github.com/HarmanPreet-Singh-XYT/madfeed'),
('madfeed', 'web', 'https://madfeed.vercel.app');

INSERT INTO support_info (app_id, email, website, phone) VALUES
('madfeed', 'harmanpreetsingh@programmer.net', 'https://devpost.com/software/madfeed-conversations-become-requests', '');

INSERT INTO additional_info (app_id, release_date, category, size, developer, publisher, version) VALUES
('madfeed', '2026-11-01', 'AI & ML', '', 'Harmanpreet Singh', 'Harmanita', '');

INSERT INTO legal_links (app_id, privacy_policy, terms_of_service) VALUES
('madfeed', '', '');


--
-- Data for app: politislop
--
INSERT INTO app_details (id, name, icon, is_private, header_image, trailer_url, description, demo_link, short_description, has_in_app_purchases) VALUES
('politislop', 'PolitiSlop - AI & Fact Checks for Political Speech', '/politislop/hero.jpg', FALSE, '/politislop/hero.jpg', NULL, $md$# PolitiSlop

A chat-driven investigator for political speech. Ask it to find a speech and it locates it on YouTube, transcribes it, scores how likely the text is to be AI-generated, extracts the factual claims and checks them.

## What it does

- **Find**: a browser agent (Browserbase and Stagehand) searches YouTube for the speech you describe.
- **Transcribe**: ElevenLabs Scribe produces the transcript, with live transcription tokens for streamed audio.
- **Detect**: AI-likelihood scoring of the text with GPTZero, with a configurable alert threshold.
- **Verify**: claims are extracted and matched against existing human fact-checks (Google Fact Check Tools) and official figures (FRED).
- **Explore**: library, leaderboard, map view, live detection and audio tools (dubbing, voice isolation, sound effects).
- **Alert**: speeches scoring above a threshold post to a webhook.
$md$, NULL, 'A chat-driven investigator that finds political speeches, transcribes them, scores AI-generated text and fact-checks the claims.', FALSE);

INSERT INTO card_details (app_id, image, type, title, description) VALUES
('politislop', '/politislop/hero.jpg', 'development + design', 'PolitiSlop - AI & Fact Checks for Political Speech', 'Finds a political speech on YouTube with a browser agent, transcribes it, scores how AI-generated it reads, and checks the factual claims against existing fact-checks and official data.');

INSERT INTO card_tech (app_id, tech) VALUES
('politislop', 'Next.js'), ('politislop', 'TypeScript'), ('politislop', 'Browserbase'), ('politislop', 'Stagehand'), ('politislop', 'ElevenLabs'), ('politislop', 'OpenAI'), ('politislop', 'PostgreSQL');

INSERT INTO buttons_config (app_id, wishlist, share, demo) VALUES
('politislop', FALSE, TRUE, FALSE);

INSERT INTO screenshots (app_id, url, display_order) VALUES
('politislop', '/politislop/hero.jpg', 0);

INSERT INTO tech_stack (app_id, technology) VALUES
('politislop', 'Next.js'), ('politislop', 'React'), ('politislop', 'TypeScript'), ('politislop', 'Browserbase'), ('politislop', 'Stagehand'), ('politislop', 'ElevenLabs Scribe'), ('politislop', 'GPTZero'), ('politislop', 'OpenAI'), ('politislop', 'PostgreSQL');

INSERT INTO store_links (app_id, platform, url) VALUES
('politislop', 'github', 'https://github.com/HarmanPreet-Singh-XYT/Politishop');

INSERT INTO support_info (app_id, email, website, phone) VALUES
('politislop', 'harmanpreetsingh@programmer.net', 'https://devpost.com/software/politislop', '');

INSERT INTO additional_info (app_id, release_date, category, size, developer, publisher, version) VALUES
('politislop', '2026-09-20', 'Civic Tech', '', 'Harmanpreet Singh', 'Harmanita', '');

INSERT INTO legal_links (app_id, privacy_policy, terms_of_service) VALUES
('politislop', '', '');


--
-- Data for app: blendeye
--
INSERT INTO app_details (id, name, icon, is_private, header_image, trailer_url, description, demo_link, short_description, has_in_app_purchases) VALUES
('blendeye', 'BlendEye - Autonomous AI Film Director Studio', '/blendeye/logo.png', FALSE, '/blendeye/banner.jpg', 'https://www.youtube.com/watch?v=O1t6fcPeq6U', $md$# BlendEye

**The Autonomous AI Film Director Studio, Production Planner and Pre-Shoot Simulator.** Plan the vision, simulate the performance, direct the film before shooting a single frame.

## Four director workspaces

1. **Studio and scene planning**: an interactive story canvas, multi-scene narrative hierarchy, an AI bridge-scene architect, a production stripboard, a location scouting board, a 2D camera-blocking floor plan engine, a tension and pacing curve, and a territory heatmap.
2. **Pre-shoot simulation**: "the Hot Seat" time-gated character interrogation, a friction and chemistry bench, and an audio table-read studio with a voice timbre engine.
3. **Generation backlot**: chained video generation with Gemini Omni Flash, anamorphic storyboards and concept art, a director's lookbook, an AI score synthesizer, and alternate directorial takes.
4. **Showrunner AI co-pilot**: a Showrunner grounded in ClickHouse over MCP, a natural-language studio commander, a script supervisor and continuity inspector, film fusion, takes version control, a character lab and an asset hub.

Cinematic precedent data in ClickHouse is hand-authored demo data, not measured box-office figures.
$md$, 'https://blendeye-open.vercel.app', 'An AI film director studio that plans, simulates and generates a film before a single frame is shot.', FALSE);

INSERT INTO card_details (app_id, image, type, title, description) VALUES
('blendeye', '/blendeye/banner.jpg', 'development + design', 'BlendEye - Autonomous AI Film Director Studio', 'A director''s operating system for pre-production: scene planning, character interrogation, table reads, video generation with Gemini Omni Flash, and a Showrunner copilot grounded in ClickHouse via MCP.');

INSERT INTO card_tech (app_id, tech) VALUES
('blendeye', 'Next.js'), ('blendeye', 'FastAPI'), ('blendeye', 'ClickHouse'), ('blendeye', 'MCP'), ('blendeye', 'Gemini'), ('blendeye', 'Supabase'), ('blendeye', 'Python'), ('blendeye', 'TypeScript');

INSERT INTO buttons_config (app_id, wishlist, share, demo) VALUES
('blendeye', FALSE, TRUE, TRUE);

INSERT INTO screenshots (app_id, url, display_order) VALUES
('blendeye', '/blendeye/banner.jpg', 0), ('blendeye', '/blendeye/shot1.jpg', 1), ('blendeye', '/blendeye/shot2.jpg', 2), ('blendeye', '/blendeye/shot3.jpg', 3), ('blendeye', '/blendeye/shot4.jpg', 4), ('blendeye', '/blendeye/shot5.jpg', 5);

INSERT INTO tech_stack (app_id, technology) VALUES
('blendeye', 'Next.js'), ('blendeye', 'FastAPI'), ('blendeye', 'Python'), ('blendeye', 'ClickHouse'), ('blendeye', 'mcp-clickhouse'), ('blendeye', 'Gemini Omni Flash'), ('blendeye', 'Supabase'), ('blendeye', 'React Flow');

INSERT INTO store_links (app_id, platform, url) VALUES
('blendeye', 'github', 'https://github.com/HarmanPreet-Singh-XYT/blendeye-open'),
('blendeye', 'web', 'https://blendeye-open.vercel.app');

INSERT INTO support_info (app_id, email, website, phone) VALUES
('blendeye', 'harmanpreetsingh@programmer.net', 'https://devpost.com/software/blendeye-autonomous-ai-film-director-studio', '');

INSERT INTO additional_info (app_id, release_date, category, size, developer, publisher, version) VALUES
('blendeye', '2026-09-16', 'Art & Design', '', 'Harmanpreet Singh', 'Harmanita', '');

INSERT INTO legal_links (app_id, privacy_policy, terms_of_service) VALUES
('blendeye', '', '');


--
-- Data for app: langpeanut
--
INSERT INTO app_details (id, name, icon, is_private, header_image, trailer_url, description, demo_link, short_description, has_in_app_purchases) VALUES
('langpeanut', 'langPeanut - Autonomous Localization & SEO (Agentic Workflows Hackathon)', '', FALSE, '/langpeanut/shot1.jpg', 'https://www.youtube.com/watch?v=V51cDEqzdqw', $md$# langPeanut

**A multi-agent localization and growth platform.** A 6-agent engine that refactors real codebases with byte-exact AST precision, a central copilot that drives the whole toolchain conversationally, and an independent SEO growth studio, all sharing one Go core and reachable from a CLI, a TUI, a zero-build web Studio or a hosted GitHub bot.

## The problem

Retrofitting localization is manual and error-prone: hunting hardcoded strings across thousands of lines, hand-writing locale catalogs (`.arb`, `.json`, `.xcstrings`, `strings.xml`) and rewriting source to call the right framework API. Regex and single-prompt LLMs make it worse: they hallucinate syntax, delete comments and corrupt ICU placeholders.

## The approach

- Real tree-sitter parsers (TSX, Dart, Swift, Kotlin) with deterministic byte-range patching. The LLM never rewrites a whole file.
- A 4-tier verification critic.
- A 19-tool copilot and a 5-agent SEO studio built on the same "deterministic tool plus narrow LLM judgment" pattern.
- A hosted GitHub App that clones repos and opens localization PRs.

## Results

On a 10-case adversarial benchmark: **100% compile pass rate and 0.0% formatting drift**, versus roughly 20% for naive regex and 42% for a zero-shot LLM. The benchmark runs offline in seconds at no cost, and the tool works with no API key.
$md$, NULL, 'A multi-agent platform that localizes real codebases with AST-exact patches, then optimizes the translated copy for local search.', FALSE);

INSERT INTO card_details (app_id, image, type, title, description) VALUES
('langpeanut', '/langpeanut/shot1.jpg', 'development', 'langPeanut - Autonomous Localization & SEO', 'A 6-agent localization engine that refactors real codebases with tree-sitter AST precision, plus a conversational copilot and an SEO studio. 100% compile pass rate and 0% formatting drift on a 10-case adversarial benchmark.');

INSERT INTO card_tech (app_id, tech) VALUES
('langpeanut', 'Go'), ('langpeanut', 'tree-sitter'), ('langpeanut', 'LLM Agents'), ('langpeanut', 'Bubble Tea'), ('langpeanut', 'GitHub App'), ('langpeanut', 'SEO');

INSERT INTO buttons_config (app_id, wishlist, share, demo) VALUES
('langpeanut', FALSE, TRUE, FALSE);

INSERT INTO screenshots (app_id, url, display_order) VALUES
('langpeanut', '/langpeanut/shot1.jpg', 0), ('langpeanut', '/langpeanut/shot2.jpg', 1), ('langpeanut', '/langpeanut/shot3.jpg', 2), ('langpeanut', '/langpeanut/shot4.jpg', 3);

INSERT INTO tech_stack (app_id, technology) VALUES
('langpeanut', 'Go'), ('langpeanut', 'tree-sitter'), ('langpeanut', 'Bubble Tea'), ('langpeanut', 'Claude'), ('langpeanut', 'OpenAI'), ('langpeanut', 'Gemini'), ('langpeanut', 'GitHub Apps');

INSERT INTO store_links (app_id, platform, url) VALUES
('langpeanut', 'github', 'https://github.com/HarmanPreet-Singh-XYT/langpeanut-ai');

INSERT INTO support_info (app_id, email, website, phone) VALUES
('langpeanut', 'harmanpreetsingh@programmer.net', 'https://devpost.com/software/langpeanut-autonomous-localization-seo-optimization', '');

INSERT INTO additional_info (app_id, release_date, category, size, developer, publisher, version) VALUES
('langpeanut', '2026-09-15', 'Developer Tools', '', 'Harmanpreet Singh', 'Harmanita', '');

INSERT INTO legal_links (app_id, privacy_policy, terms_of_service) VALUES
('langpeanut', '', '');


--
-- Data for app: razeqa
--
INSERT INTO app_details (id, name, icon, is_private, header_image, trailer_url, description, demo_link, short_description, has_in_app_purchases) VALUES
('razeqa', 'RazeQA - Autonomous Intent-to-Verification Engine', '', FALSE, '/razeqa/architecture.png', 'https://www.youtube.com/watch?v=pqsBWAL0rRY', $md$# RazeQA

**An AI system that watches you code and autonomously tests, verifies and produces forensic proof plus one-click fixes for every change, without you leaving your coding agent.**

## The closed loop

1. **Coding agent bridge**: plugs into Claude Code, Cursor and similar agents and streams not just what changed but why, the prompt summary and the agent's reasoning, over a persistent WebSocket daemon.
2. **Autonomous PR testing engine**: uses the intent-enriched diff to plan user journeys, runs a sandboxed Playwright session, spots visual regressions, and packages forensic proof (trace, video, DOM snapshot) with a ready-to-paste remediation prompt.

## Multi-model, via AWS Strands

Claude Sonnet for code reasoning, Claude Haiku for fast browser navigation, and Gemini Flash for pixel-level visual inspection.

## Three-lane review and a verified fixer

Compliance, security and code review run as separate lanes with separate severity ladders. A finding can be sent to a repair agent that generates several candidate patches, verifies each in a throwaway sandbox and keeps the smallest survivor. A fix is accepted only if it did not weaken any test or CI gate and its new regression test fails before the patch and passes after.
$md$, 'https://razeqa.vercel.app', 'Captures what your coding agent meant to do, then tests the PR in a real browser and returns forensic proof and a verified fix.', FALSE);

INSERT INTO card_details (app_id, image, type, title, description) VALUES
('razeqa', '/razeqa/architecture.png', 'development', 'RazeQA - Autonomous Intent-to-Verification Engine', 'Streams your coding agent''s intent, plans and runs browser journeys on the PR, and returns video, trace and DOM proof with a paste-back fix. Fixes are accepted only when a new regression test fails before and passes after.');

INSERT INTO card_tech (app_id, tech) VALUES
('razeqa', 'Python'), ('razeqa', 'AWS Strands'), ('razeqa', 'Claude'), ('razeqa', 'Gemini'), ('razeqa', 'Playwright'), ('razeqa', 'WebSockets');

INSERT INTO buttons_config (app_id, wishlist, share, demo) VALUES
('razeqa', FALSE, TRUE, TRUE);

INSERT INTO screenshots (app_id, url, display_order) VALUES
('razeqa', '/razeqa/architecture.png', 0), ('razeqa', '/razeqa/shot1.jpg', 1), ('razeqa', '/razeqa/shot2.jpg', 2), ('razeqa', '/razeqa/shot3.jpg', 3), ('razeqa', '/razeqa/shot4.jpg', 4), ('razeqa', '/razeqa/shot5.jpg', 5);

INSERT INTO tech_stack (app_id, technology) VALUES
('razeqa', 'Python'), ('razeqa', 'AWS Strands Agents SDK'), ('razeqa', 'Claude Sonnet'), ('razeqa', 'Claude Haiku'), ('razeqa', 'Gemini'), ('razeqa', 'Playwright'), ('razeqa', 'FastAPI');

INSERT INTO store_links (app_id, platform, url) VALUES
('razeqa', 'github', 'https://github.com/HarmanPreet-Singh-XYT/RazeQA'),
('razeqa', 'web', 'https://razeqa.vercel.app');

INSERT INTO support_info (app_id, email, website, phone) VALUES
('razeqa', 'harmanpreetsingh@programmer.net', 'https://devpost.com/software/razeqa-autonomous-intent-to-verification-engine', '');

INSERT INTO additional_info (app_id, release_date, category, size, developer, publisher, version) VALUES
('razeqa', '2026-09-14', 'Developer Tools', '', 'Harmanpreet Singh', 'Harmanita', '');

INSERT INTO legal_links (app_id, privacy_policy, terms_of_service) VALUES
('razeqa', '', '');


--
-- Data for app: scoutgraph
--
INSERT INTO app_details (id, name, icon, is_private, header_image, trailer_url, description, demo_link, short_description, has_in_app_purchases) VALUES
('scoutgraph', 'ScoutGraph - Autonomous Tech Scout', '', FALSE, '/scoutgraph/shot1.jpg', 'https://youtu.be/Sq4NgVQP5LI', $md$# ScoutGraph

An autonomous tech scout. It watches GitHub, Hacker News, SEC EDGAR and the YouTube channels you follow, kills the hype with an adversarial critic, attaches real learning resources, and publishes a daily edition plus a long read that you can read, annotate and argue with.

## The problem

Mainstream feeds show you a breakthrough nine days after it happened. By then the repo has stars, the round is closed and the tool is crowded. Aggregators reward volume, not signal.

## How it works

A resumable state machine: deterministic retrieval underneath, ten AI decisions on top, one trace event and one cache key per stage. A killed run resumes from its snapshot instead of repeating work.

## What makes it different

- **No hallucinated links**: the LLM emits ids, never URLs. URLs are attached from a ledger of what the pipeline actually retrieved, and the database enforces it with foreign keys.
- **Adversarial filtering**: a named Skeptic argues against every item, and every suppression is a row with a rule id and a reason you can inspect and rescue.
- **Entity timelines**: companies, projects and models accumulate events so you see an arc, not a headline.
- **Trackers as views**: funding raises (from SEC Form D filings) and model releases are views over the same core.
$md$, 'https://scout-graph.vercel.app', 'An autonomous scout that finds tech signals from primary sources, filters hype with an adversarial critic, and publishes a daily edition.', FALSE);

INSERT INTO card_details (app_id, image, type, title, description) VALUES
('scoutgraph', '/scoutgraph/shot1.jpg', 'development', 'ScoutGraph - Autonomous Tech Scout', 'Watches GitHub, Hacker News, SEC EDGAR and YouTube, argues against every item with a Skeptic agent, and publishes a daily edition where every link is traceable to a retrieved source.');

INSERT INTO card_tech (app_id, tech) VALUES
('scoutgraph', 'TypeScript'), ('scoutgraph', 'Next.js'), ('scoutgraph', 'Supabase'), ('scoutgraph', 'Gemini'), ('scoutgraph', 'LLM Agents'), ('scoutgraph', 'SEC EDGAR');

INSERT INTO buttons_config (app_id, wishlist, share, demo) VALUES
('scoutgraph', FALSE, TRUE, TRUE);

INSERT INTO screenshots (app_id, url, display_order) VALUES
('scoutgraph', '/scoutgraph/shot1.jpg', 0), ('scoutgraph', '/scoutgraph/shot2.jpg', 1), ('scoutgraph', '/scoutgraph/shot3.jpg', 2), ('scoutgraph', '/scoutgraph/shot4.jpg', 3);

INSERT INTO tech_stack (app_id, technology) VALUES
('scoutgraph', 'TypeScript'), ('scoutgraph', 'Next.js'), ('scoutgraph', 'Supabase'), ('scoutgraph', 'Gemini API'), ('scoutgraph', 'Notion API'), ('scoutgraph', 'Resend'), ('scoutgraph', 'GitHub API'), ('scoutgraph', 'SEC EDGAR');

INSERT INTO store_links (app_id, platform, url) VALUES
('scoutgraph', 'github', 'https://github.com/HarmanPreet-Singh-XYT/ScoutGraph'),
('scoutgraph', 'web', 'https://scout-graph.vercel.app');

INSERT INTO support_info (app_id, email, website, phone) VALUES
('scoutgraph', 'harmanpreetsingh@programmer.net', '', '');

INSERT INTO additional_info (app_id, release_date, category, size, developer, publisher, version) VALUES
('scoutgraph', '2026-09-13', 'AI & ML', '', 'Harmanpreet Singh', 'Harmanita', '');

INSERT INTO legal_links (app_id, privacy_policy, terms_of_service) VALUES
('scoutgraph', '', '');
