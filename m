From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: split helptag generation into a hook
Date: Sun, 12 Sep 2021 13:24:12 +0000
Message-ID: <136601.c917635766@nixpkgs.nixlore.dev>
In-Reply-To: <136601@nixpkgs.nixlore.dev>
References: <136601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136601#issuecomment-917635766
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On  master 5da2746c8da3717cd5792d9804da16103af1a169, `nix-build -A vimPlugins.telescope-fzf-native-nvim`  as well as the purer `nix build .#vimPlugins.telescope-fzf-native-nvim`  work for me ?
