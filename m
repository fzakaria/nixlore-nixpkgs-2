From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [ZHF] perlPackages.TextBibTeX: use lib instead of lib64 on aarch64
Date: Fri, 14 May 2021 15:31:28 +0000
Message-ID: <122567.c841317288@nixpkgs.nixlore.dev>
In-Reply-To: <122567@nixpkgs.nixlore.dev>
References: <122567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122567#issuecomment-841317288
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122567` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- manim
- texlive.combined.scheme-full

  3 packages built:

- biber
- perl530Packages.TextBibTeX
- perl532Packages.TextBibTeX
