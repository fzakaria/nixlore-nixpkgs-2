From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mongodb-4_0: fixed
Date: Fri, 24 Jun 2022 16:16:09 +0000
Message-ID: <178881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178881
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* mongodb-4_0: fixed
* mongodb-4_2: fixed

This PR is a breakdown of *currently* working parts of #171928 (stale PR)

Makes MongoDB 4_0 and 4_02 available while newer versions (4.4 & 5) are still broken.

I have refrained from doing further changes (like refactoring) in order to keep PR simple.

@bryanasdev000 Please review.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/178881
base-commit: c110d8148b20691792e97621cfffb5fc12422b5e
