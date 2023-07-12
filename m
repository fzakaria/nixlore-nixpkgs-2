From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "irrd: init at 4.2.6"
Date: Wed, 12 Jul 2023 09:55:46 +0000
Message-ID: <242957.c1632206419@nixpkgs.nixlore.dev>
In-Reply-To: <242957@nixpkgs.nixlore.dev>
References: <242957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242957#issuecomment-1632206419
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we use upstream lockfiles in all kinds of places (Npm/Yarn, Ruby, Go, Rust)

For those we don't have any alternative. For Python packages we do have a better option available that profits from security updates applied in Nixpkgs.
