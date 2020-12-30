From: "BBBSnowball" <BBBSnowball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cntr: 1.2.1 -> 1.4.1
Date: Wed, 30 Dec 2020 06:33:45 +0000
Message-ID: <107942.c752346207@nixpkgs.nixlore.dev>
In-Reply-To: <107942@nixpkgs.nixlore.dev>
References: <107942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107942#issuecomment-752346207
X-GitHub-Login: BBBSnowball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

works on x86_64 and aarch64:

```
$ nix run github:NixOS/nixpkgs/f91d7cf059f4eb7825214febba7b4ddf003e34ea#cntr
Usage:
  /nix/store/spn5ca2a84wwwpc5x5bnklizbvjhzk1k-cntr-1.4.1/bin/cntr COMMAND [ARGUMENTS ...]
/nix/store/spn5ca2a84wwwpc5x5bnklizbvjhzk1k-cntr-1.4.1/bin/cntr: Argument command is required
```
