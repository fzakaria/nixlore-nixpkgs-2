From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl: 7.76.1 -> 7.77.0
Date: Sat, 29 May 2021 13:28:27 +0000
Message-ID: <124502.c850833782@nixpkgs.nixlore.dev>
In-Reply-To: <124502@nixpkgs.nixlore.dev>
References: <124502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124502#issuecomment-850833782
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Migrated to `--with-openssl` and from `sslSupport` to `opensslSupport` treewide. But that probably doesn't fix anything on darwin, no?
