From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.unite-shell: rename to gnomeExtensions.unite
Date: Tue, 19 Jan 2021 18:11:54 +0000
Message-ID: <109880.c763025446@nixpkgs.nixlore.dev>
In-Reply-To: <109880@nixpkgs.nixlore.dev>
References: <109880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109880#issuecomment-763025446
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should be fine now. Please verify that the [alias](https://github.com/NixOS/nixpkgs/pull/109880/files#diff-29ed0f5fda84c91253503c1664d60a194a324e29518d472adf846f30b8db52e3R733) is correct. I'm not sure this is the correct way. Should a set be used or is this fine?

Good catch. Actually I am not sure but looking at other examples we maybe want it? https://github.com/rhoriguchi/nixpkgs/blob/unite/pkgs/top-level/aliases.nix#L197
