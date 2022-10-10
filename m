From: "seberm" <seberm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lnd: 0.15.1-beta -> 0.15.2-beta
Date: Mon, 10 Oct 2022 08:50:01 +0000
Message-ID: <195337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195337
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
Update LND to v0.15.2-beta due to a bug which is causing nodes to be unable to parse certain large blocks.

More info:
- https://github.com/lightningnetwork/lnd/releases/tag/v0.15.2-beta
- https://github.com/lightningnetwork/lnd/issues/7002
- https://twitter.com/brqgoo/status/1579216353780957185?s=20&t=uK08N1jtlLzRzlAHIGzaXw

@prusnak Could you please review? Thanks a lot!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/195337
base-commit: 91d1eb9f2a9c4e3c9d68a59f6c0cada8c63d5340
