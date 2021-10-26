From: "dankamongmen" <dankamongmen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notcurses: 2.4.2 -> 2.4.8
Date: Tue, 26 Oct 2021 17:58:24 +0000
Message-ID: <143031.c952177757@nixpkgs.nixlore.dev>
In-Reply-To: <143031@nixpkgs.nixlore.dev>
References: <143031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143031#issuecomment-952177757
X-GitHub-Login: dankamongmen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ooooh one thing though is that it can now use libgpm for mouse in the linux console. i'm not sure of the state of nixos libgpm, and didn't attempt to add this support. it wouldn't be added on darwin in any case.
