From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.pytest-flakes: 4.0.4 -> 4.0.5
Date: Mon, 06 Dec 2021 22:52:40 +0000
Message-ID: <149086.r824576871@nixpkgs.nixlore.dev>
In-Reply-To: <149086@nixpkgs.nixlore.dev>
References: <149086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149086#pullrequestreview-824576871
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/149086

5 packages marked as broken and skipped:
python38Packages.pytest-quickcheck python38Packages.tvdb_api python39Packages.pytest-quickcheck python39Packages.tvdb_api tvnamer

1 package failed to build:
home-assistant

14 packages built:
cryptop mnamer python38Packages.allure-pytest python38Packages.ics python38Packages.pysychonaut python38Packages.pytest-flakes python38Packages.requests-cache python38Packages.url-normalize python39Packages.allure-pytest python39Packages.ics python39Packages.pysychonaut python39Packages.pytest-flakes python39Packages.requests-cache python39Packages.url-normalize
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
