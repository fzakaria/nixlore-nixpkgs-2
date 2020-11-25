From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensc: 0.20.0 -> 0.21.0
Date: Wed, 25 Nov 2020 13:22:05 +0000
Message-ID: <104814.c733702979@nixpkgs.nixlore.dev>
In-Reply-To: <104814@nixpkgs.nixlore.dev>
References: <104814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104814#issuecomment-733702979
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backports:
- `20.09` f900be57309f0063dcae6f926f2e69871547efbc
- `20.03` 9518fac712ca001009bd12a3c94621f1ee805657

I built `chrome-token-signing libdigidoc libdigidocpp qdigidoc rng-tools tpm2-pkcs11 opensc` to test the backports.
