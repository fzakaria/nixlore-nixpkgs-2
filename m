From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: 2.38 -> 2.39
Date: Thu, 25 Aug 2022 07:38:16 +0000
Message-ID: <185297.c1226891752@nixpkgs.nixlore.dev>
In-Reply-To: <185297@nixpkgs.nixlore.dev>
References: <185297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185297#issuecomment-1226891752
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased against current master to include all the `master` fixes (mostly pin to held back `binutils-2.38`). Piled on a few more fixes for a small number of leaf packages. Should be good enough shape to request a new jobset to weed out the rest of failures.
