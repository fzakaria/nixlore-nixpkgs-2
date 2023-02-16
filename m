From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arpack: 3.8.0 -> 3.9.1
Date: Thu, 16 Feb 2023 21:42:40 +0000
Message-ID: <216404.c1433750947@nixpkgs.nixlore.dev>
In-Reply-To: <216404@nixpkgs.nixlore.dev>
References: <216404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216404#issuecomment-1433750947
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

igraph fails with

> Error at src/linalg/arpack.c:1091 : ARPACK error - Could not build an Arnoldi factorization.

See https://github.com/igraph/igraph/issues/2311
