From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.channels-redis: 2.4.0 -> 3.2.0
Date: Tue, 22 Dec 2020 19:13:06 +0000
Message-ID: <107392.c749725432@nixpkgs.nixlore.dev>
In-Reply-To: <107392@nixpkgs.nixlore.dev>
References: <107392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107392#issuecomment-749725432
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107392` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- python37Packages.channels-redis
- python38Packages.channels-redis
- python39Packages.channels-redis
```
Ran 0 tests in 0.000s
```
Please add ``doCheck = false;`` and a pythonImportsCheck.
