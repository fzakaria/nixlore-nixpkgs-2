From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: 6.2 -> 6.3
Date: Mon, 24 Jan 2022 07:51:16 +0000
Message-ID: <146685.c1019808697@nixpkgs.nixlore.dev>
In-Reply-To: <146685@nixpkgs.nixlore.dev>
References: <146685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146685#issuecomment-1019808697
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [ ] `squishyball` now won't build, probably due to this update: https://hydra.nixos.org/build/164574558

Maybe you've seen a similar error already?  I see you dropped a flag for this build, but reintroducing it doesn't fix this error.
