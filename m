From: "bcc32" <bcc32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.fzf: Patch hardcoded path to fzf binary
Date: Thu, 12 Jan 2023 02:50:00 +0000
Message-ID: <210294.c1379744253@nixpkgs.nixlore.dev>
In-Reply-To: <210294@nixpkgs.nixlore.dev>
References: <210294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210294#issuecomment-1379744253
X-GitHub-Login: bcc32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tested this by building an app that uses fzf and saw that it no longer fails to exec `fzf`.
