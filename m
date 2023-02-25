From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blockers for dropping the unsupported LibreSSL 3.4
Date: Sat, 25 Feb 2023 22:45:33 +0000
Message-ID: <216207.c1445220922@nixpkgs.nixlore.dev>
In-Reply-To: <216207@nixpkgs.nixlore.dev>
References: <216207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216207#issuecomment-1445220922
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

all of darwin depends on 3_4 at the moment.
https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/darwin/apple-source-releases/network_cmds/default.nix

@ajs124 You've pinned to 3.4, do you know if by any chance we can upgrade to 3.5 ?
maybe @matthewbauer ?
