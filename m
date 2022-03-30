From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use lib.getLib for OpenSSL libraries
Date: Wed, 30 Mar 2022 16:30:40 +0000
Message-ID: <166430.c1083362603@nixpkgs.nixlore.dev>
In-Reply-To: <166430@nixpkgs.nixlore.dev>
References: <166430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166430#issuecomment-1083362603
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build perlPackages.CryptSSLeay perlPackages.CryptOpenSSLX509 perlPackages.CryptOpenSSLRSA perlPackages.CryptOpenSSLRandom perlPackages.CryptOpenSSLBignum perlPackages.CryptOpenSSLAES perlPackages.NetSSLeay
