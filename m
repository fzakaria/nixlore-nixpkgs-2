From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Wed, 24 Feb 2021 15:25:50 +0000
Message-ID: <113757.c785154860@nixpkgs.nixlore.dev>
In-Reply-To: <113757@nixpkgs.nixlore.dev>
References: <113757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113757#issuecomment-785154860
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- pytest-timeout blocks https://hydra.nixos.org/build/137344189 and fails many other jobs
- tarball fails because of an eval error https://hydra.nixos.org/build/137507384
