From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages_15: missing libffi.so.8 at runtime
Date: Tue, 07 Feb 2023 19:38:05 +0000
Message-ID: <214282.c1421341312@nixpkgs.nixlore.dev>
In-Reply-To: <214282@nixpkgs.nixlore.dev>
References: <214282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214282#issuecomment-1421341312
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you check if `staging-next` is working? Looks very close to the regression fixed in https://github.com/NixOS/nixpkgs/pull/213185 (did not get to `master` yet).
