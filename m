From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cloudscraper: init at 1.2.52
Date: Mon, 28 Dec 2020 15:06:02 +0000
Message-ID: <107796.c751742069@nixpkgs.nixlore.dev>
In-Reply-To: <107796@nixpkgs.nixlore.dev>
References: <107796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107796#issuecomment-751742069
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107796` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python37Packages.cloudscraper
- python38Packages.cloudscraper
- python39Packages.cloudscraper
```
ERROR: Could not find a version that satisfies the requirement pyparsing>=2.4.7 (from cloudscraper)
ERROR: No matching distribution found for pyparsing>=2.4.7
```
