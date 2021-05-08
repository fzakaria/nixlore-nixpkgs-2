From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: formatted with nixpkgs-fmt
Date: Sat, 08 May 2021 21:26:37 +0000
Message-ID: <95050.c835521781@nixpkgs.nixlore.dev>
In-Reply-To: <95050@nixpkgs.nixlore.dev>
References: <95050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95050#issuecomment-835521781
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I picked it up, I:
- rebased the branch on the current master
- ran nixpkgs-fmt with the current version and squashed the commits
- removed `literalExample` since the example isn't a string anymore
