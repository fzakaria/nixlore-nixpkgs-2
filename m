From: "kyren" <kyren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-21.11] Fix shairport-sync module to create and set an explicit group
Date: Fri, 03 Dec 2021 14:45:37 +0000
Message-ID: <148449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148449
X-GitHub-Login: kyren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a backport of https://github.com/NixOS/nixpkgs/pull/148388 for 21.11

I'm not sure if I'm doing this backport PR correctly or not, let me know if I should have done this differently.  The PR for master doesn't apply cleanly to release-21.11 so I don't think it could have been done via the bot?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/148449
base-commit: 510df24e58ee33baa43c285809b4723d70aadbc9
