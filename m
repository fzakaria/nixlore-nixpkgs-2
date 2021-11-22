From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glm: fix aarch64-darwin build by fixing cmake warnings
Date: Mon, 22 Nov 2021 21:59:11 +0000
Message-ID: <147051.c975954866@nixpkgs.nixlore.dev>
In-Reply-To: <147051@nixpkgs.nixlore.dev>
References: <147051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147051#issuecomment-975954866
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 147051` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- asymptote

  3 packages failed to build:

- openrw
- pymol
- shadered

  3 packages built:

- glm
- gource
- projectm
