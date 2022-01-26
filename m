From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rng-tools: fix path to opensc-pkcs11 shared lib
Date: Wed, 26 Jan 2022 19:12:42 +0000
Message-ID: <156889.c1022509874@nixpkgs.nixlore.dev>
In-Reply-To: <156889@nixpkgs.nixlore.dev>
References: <156889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156889#issuecomment-1022509874
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty sure you don't need the `()` around `withPkcs11`.
