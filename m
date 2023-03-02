From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: Split into tbb_2020_3 and tbb_2021_8
Date: Thu, 02 Mar 2023 22:09:38 +0000
Message-ID: <217585.c1452617554@nixpkgs.nixlore.dev>
In-Reply-To: <217585@nixpkgs.nixlore.dev>
References: <217585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217585#issuecomment-1452617554
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix build --no-link github:NixOS/nixpkgs/pull/217585/merge#pkgsLLVM.tbb{,_2020_3,_2021_8}` succeded for me. I think it's a good proxy as a clang build test.
