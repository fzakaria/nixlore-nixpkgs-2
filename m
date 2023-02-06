From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [OCaml/buildDunePackage] tell dune where to install doc and man
Date: Mon, 06 Feb 2023 13:14:25 +0000
Message-ID: <211748.r1285166622@nixpkgs.nixlore.dev>
In-Reply-To: <211748@nixpkgs.nixlore.dev>
References: <211748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211748#pullrequestreview-1285166622
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This does not work with dune 1:

> dune: unknown option `--doc', did you mean `--dev' ?
>       unknown option `--man'.
