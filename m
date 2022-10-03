From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: Fix systemd-{cryptenroll,cryptsetup} TPM2 and FIDO2 support (attempt #3)
Date: Mon, 03 Oct 2022 17:16:21 +0000
Message-ID: <189676.c1265773020@nixpkgs.nixlore.dev>
In-Reply-To: <189676@nixpkgs.nixlore.dev>
References: <189676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189676#issuecomment-1265773020
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone interested, I wrote a FIDO2 test using QEMU with CanoKey support in https://github.com/oxalica/nixpkgs/commit/d75bc7b6c040fa0774aaa8d11e3c231120ab88d5, which depends on #194254.
