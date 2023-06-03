From: "daemonspudguy" <daemonspudguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steamtinkerlaunch: Missing `xxd` dependency and write protections
Date: Sat, 03 Jun 2023 22:55:09 +0000
Message-ID: <226086.c1575245465@nixpkgs.nixlore.dev>
In-Reply-To: <226086@nixpkgs.nixlore.dev>
References: <226086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226086#issuecomment-1575245465
X-GitHub-Login: daemonspudguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantam @urandom2 so, Steam Tinker Launch on NixOS is currently 100% useless when installed through nixpkgs because it can't remove a file in its config folder. Should the package even exist if it flat out doesn't work?
