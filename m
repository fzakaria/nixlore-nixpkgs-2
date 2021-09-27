From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Mon, 27 Sep 2021 02:54:31 +0000
Message-ID: <121583.c927482699@nixpkgs.nixlore.dev>
In-Reply-To: <121583@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583#issuecomment-927482699
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ShamrockLee Can you add comments to clarify purpose, inputs/outputs. (Like [here](https://github.com/NixOS/nixpkgs/blob/master/lib/attrsets.nix)). Specially at `registry-lib.nix`, `openvsx/default.nix`. Also run `nixpkgs-fmt` on files.
