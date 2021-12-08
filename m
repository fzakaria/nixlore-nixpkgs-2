From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs-17_x: fix darwin build by backporting an upstream patch
Date: Wed, 08 Dec 2021 17:08:37 +0000
Message-ID: <149556.c989003692@nixpkgs.nixlore.dev>
In-Reply-To: <149556@nixpkgs.nixlore.dev>
References: <149556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149556#issuecomment-989003692
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it still doesn't compile on x86_64-darwin, but at least aarch64-darwin works now.
