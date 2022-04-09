From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: patch certificate CN verification
Date: Sat, 09 Apr 2022 15:45:36 +0000
Message-ID: <167993.c1094071482@nixpkgs.nixlore.dev>
In-Reply-To: <167993@nixpkgs.nixlore.dev>
References: <167993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167993#issuecomment-1094071482
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please target staging or staging-next if this is broken in the current cycle otherwise hydra will be busy for a while because of stdenv rebuild.

I'm kinda new to NixOS release process, so I have no idea how to choose between staging and staging-next.
All I can say is that right now, I can't use `nixos-unstable` anymore because of this bug.
