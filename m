From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: add wrapRc option
Date: Mon, 29 Aug 2022 19:26:17 +0000
Message-ID: <128827.c1230762809@nixpkgs.nixlore.dev>
In-Reply-To: <128827@nixpkgs.nixlore.dev>
References: <128827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128827#issuecomment-1230762809
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a bit lower we have `wrapRc = (configure != {});` maybe keep that as default for now. 
Also for more context https://github.com/NixOS/nixpkgs/issues/177375 .
