From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] ocamlPackages.ppxlib: 0.23.0 -> 0.24.0
Date: Sun, 16 Jan 2022 09:17:04 +0000
Message-ID: <154901.c1013839077@nixpkgs.nixlore.dev>
In-Reply-To: <154901@nixpkgs.nixlore.dev>
References: <154901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154901#issuecomment-1013839077
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling the tests of `ppx_repr` (which are broken with `ppxlib` 0.24.0) seems an easy way to move forward.
