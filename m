From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] opensc: add patch for CVE-2023-2977
Date: Sat, 19 Aug 2023 09:28:35 +0000
Message-ID: <249592.r1585619941@nixpkgs.nixlore.dev>
In-Reply-To: <249592@nixpkgs.nixlore.dev>
References: <249592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249592#pullrequestreview-1585619941
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds fine and functional tests show no issue.

Result of `nixpkgs-review pr 249592` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages built:

- chrome-token-signing
- hw-probe
- libdigidocpp
- libdigidocpp.bin
- libdigidocpp.dev
- libdigidocpp.lib
- opensc
- qdigidoc
- rng-tools
- step-kms-plugin
- tpm2-pkcs11
- tpm2-pkcs11.bin
- tpm2-pkcs11.dev
- vmware-horizon-client

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
