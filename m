From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pyvmomi: 8.0.0.1.1 -> 8.0.0.1.2
Date: Sun, 18 Dec 2022 14:45:52 +0000
Message-ID: <206668.r1222039015@nixpkgs.nixlore.dev>
In-Reply-To: <206668@nixpkgs.nixlore.dev>
References: <206668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206668#pullrequestreview-1222039015
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

causes regressions in the cot package:

```
https://github.com/NixOS/nixpkgs/pull/206668

2 packages failed to build:
cot python39Packages.cot

2 packages built:
python310Packages.pyvmomi python39Packages.pyvmomi
```
