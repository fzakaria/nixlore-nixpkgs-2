From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: 0.18.2 -> 0.19.3
Date: Tue, 16 Mar 2021 00:54:35 +0000
Message-ID: <115025.c799862115@nixpkgs.nixlore.dev>
In-Reply-To: <115025@nixpkgs.nixlore.dev>
References: <115025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115025#issuecomment-799862115
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of the grammars dont load in neovim master (https://github.com/neovim/neovim/pull/14076 with 0.19.3 support). I am patching neovim to improve the error messsage.
