From: "AluisioASG" <AluisioASG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.markdown-it-py: 0.6.2 -> 1.0.0; python3Packages.jupytext: 1.11.0 -> 1.11.2
Date: Sun, 09 May 2021 22:12:19 +0000
Message-ID: <121648.c835906313@nixpkgs.nixlore.dev>
In-Reply-To: <121648@nixpkgs.nixlore.dev>
References: <121648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121648#issuecomment-835906313
X-GitHub-Login: AluisioASG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this work even on NixOS/Linux?

It builds on Nix on Debian, producing `/nix/store/6vrvrhyysfzmwjkwwdaz3acgmcmcc76x-python3.8-jupytext-1.11.2` and `/nix/store/3bwqll24slf4zzxwyy4fkvk1h0r5031b-python3.9-jupytext-1.11.2` with the current master (NixOS/nixpkgs@fe50cb0ee149ab86277ab16a9f0fdd480df43eb2).

Can anyone reproduce the Hydra failure?
