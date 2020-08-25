From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: onedark-vim: Error detected while processing package
Date: Tue, 25 Aug 2020 00:58:06 +0000
Message-ID: <96062.c679440677@nixpkgs.nixlore.dev>
In-Reply-To: <96062@nixpkgs.nixlore.dev>
References: <96062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96062#issuecomment-679440677
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@basilgood That works. Is this the intended behavior of vim packages in nixpkgs? It seems odd that some modules work without manually activating them with packadd! and some do not (nvim-lsp, onedark-vim)
