From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add NixOps test
Date: Sat, 05 Sep 2020 00:26:45 +0000
Message-ID: <97166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97166
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
https://github.com/NixOS/nixpkgs/pull/91213 introduced a change that breaks NixOps.
When we have a test, something like this will be detected faster and not depend on users running into an issue.
That would increase the quality.

**To Reproduce**
Steps to reproduce the behavior:
1. break nixops
2. users complain
3. :grimacing:

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97166
