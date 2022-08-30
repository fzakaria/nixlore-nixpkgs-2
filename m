From: "sinavir" <sinavir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dokuwiki: 2020-07-29 -> 2022-07-31
Date: Tue, 30 Aug 2022 21:43:46 +0000
Message-ID: <184827.c1232200421@nixpkgs.nixlore.dev>
In-Reply-To: <184827@nixpkgs.nixlore.dev>
References: <184827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184827#issuecomment-1232200421
X-GitHub-Login: sinavir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the test is falling because the module doesn't create the right filetree (here : https://github.com/NixOS/nixpkgs/blob/3b6f1cfcf9a7fdac1dc78de2edb10031574c2ebb/nixos/modules/services/web-apps/dokuwiki.nix#L316)

Can I help you to finish this PR ?
