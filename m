From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: 2.4.0 -> 2.4.1
Date: Tue, 09 May 2023 10:18:25 +0000
Message-ID: <229168.c1539872404@nixpkgs.nixlore.dev>
In-Reply-To: <229168@nixpkgs.nixlore.dev>
References: <229168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229168#issuecomment-1539872404
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this release includes https://dev.gnupg.org/rGeae28f1bd4a5632e8f8e85b7248d1c4d4a10a5ed.
I would revert and postpone the update until the NixOS module is fixed, otherwise gpg is  essentially unusable.

Anyway, please, don't ignore the tests: the gnupg one was even linked to the package.
