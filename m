From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.ccc-nvim: init at 2022-09-25
Date: Mon, 26 Sep 2022 17:54:28 +0000
Message-ID: <193005.c1258405592@nixpkgs.nixlore.dev>
In-Reply-To: <193005@nixpkgs.nixlore.dev>
References: <193005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193005#issuecomment-1258405592
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vimPlugins.lexima-vim failed to build:
```console
Error detected while processing command line:
E154: Duplicate tag "g:lexima_disable_abbrev_trigger" in file /nix/store/4lfnv9l5dpdpc2w8kw9kjv5fpwvww3ch-vimplugin-lexima.vim-2022-09-26/./doc/lexima.txtFailed to build help tags!
``
