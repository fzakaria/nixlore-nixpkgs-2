From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/yazi: add to module-list.nix
Date: Wed, 13 Sep 2023 06:44:37 +0000
Message-ID: <254891.c1717039736@nixpkgs.nixlore.dev>
In-Reply-To: <254891@nixpkgs.nixlore.dev>
References: <254891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254891#issuecomment-1717039736
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably needs `meta.buildDocsInSandbox = false;` in `nixos/modules/programs/yazi.nix`.
