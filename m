From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: 1.34.0 -> 1.37.0
Date: Mon, 17 Apr 2023 09:16:43 +0000
Message-ID: <224621.c1510991515@nixpkgs.nixlore.dev>
In-Reply-To: <224621@nixpkgs.nixlore.dev>
References: <224621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224621#issuecomment-1510991515
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> logs.nix.ci seems down right now.

The domain changed to logs.ofborg.org.

> I guess if nixpkgs-review is happy here, it should be fine.

If hydra can build it yes otherwise we should set meta.hydraPlatforms to an empty list.
