From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtile: set PYTHONPATH before launching command
Date: Fri, 04 Aug 2023 12:00:56 +0000
Message-ID: <146290.c1665497563@nixpkgs.nixlore.dev>
In-Reply-To: <146290@nixpkgs.nixlore.dev>
References: <146290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146290#issuecomment-1665497563
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for reviving such an old PR, but this is still a problem in nixos-unstable currently (see https://github.com/NixOS/nixpkgs/issues/186243). I tested a variation of this modification on the current qtile derivation, but it didn't resolve the reported issue.
Are you still using Qtile and some fix like this? If so (or not), are you willing to help us resolve the issue? Thanks!
