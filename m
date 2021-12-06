From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/*: add trivial defaultText to options where applicable
Date: Mon, 06 Dec 2021 12:50:01 +0000
Message-ID: <147441.c986745469@nixpkgs.nixlore.dev>
In-Reply-To: <147441@nixpkgs.nixlore.dev>
References: <147441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147441#issuecomment-986745469
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that we also have a style rule that NixOS changes should be prefixed by `nixos/`: https://nixos.org/manual/nixpkgs/stable/#submitting-changes-making-patches

Mhm, so a treewide NixOS change is kind of undefined behavior. I've created a (probably naive) PR to fix that: https://github.com/NixOS/nixpkgs/pull/148996
