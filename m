From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces-systemd: do not ignore /0 gateway routes
Date: Fri, 19 Aug 2022 10:17:20 +0000
Message-ID: <187372.c1220504528@nixpkgs.nixlore.dev>
In-Reply-To: <187372@nixpkgs.nixlore.dev>
References: <187372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187372#issuecomment-1220504528
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I copied this from #93635. @duairc originally wrote that part of the code.
I don't know why I didn't notice that condition being different to the others.
