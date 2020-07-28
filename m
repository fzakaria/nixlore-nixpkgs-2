From: "billksun" <billksun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: fixup of 322d13e
Date: Tue, 28 Jul 2020 18:21:45 +0000
Message-ID: <94046.c665200281@nixpkgs.nixlore.dev>
In-Reply-To: <94046@nixpkgs.nixlore.dev>
References: <94046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94046#issuecomment-665200281
X-GitHub-Login: billksun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This error (`CERT_PKIXVerifyCert for [some https website] failed err=-5992`) just stopped me in the tracks as I am relying on `openconnect-sso` to work from home.

Is there a way to downgrade `nss` so at least I can get my VPN to work?
