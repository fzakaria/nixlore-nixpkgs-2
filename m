From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: 2.7.4 -> 2.8.0
Date: Sun, 09 Oct 2022 11:01:32 +0000
Message-ID: <195026.c1272516293@nixpkgs.nixlore.dev>
In-Reply-To: <195026@nixpkgs.nixlore.dev>
References: <195026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195026#issuecomment-1272516293
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird... I did `nix build github:r-ryantm/nixpkgs/auto-update/sssd#nixosTests.sssd`, which worked. Didn't notice the ofborg failure.
@ofborg test sssd
