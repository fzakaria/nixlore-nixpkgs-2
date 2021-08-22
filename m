From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.integers: 0.4.0 -> 0.5.1
Date: Sun, 22 Aug 2021 13:38:15 +0000
Message-ID: <135191.c903270572@nixpkgs.nixlore.dev>
In-Reply-To: <135191@nixpkgs.nixlore.dev>
References: <135191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135191#issuecomment-903270572
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `ppx_cstubs`. Please also update that library (to version [0.6.1.2](https://github.com/fdopen/ppx_cstubs/blob/0.6.1.2/CHANGES.md#0612-10082021)).
