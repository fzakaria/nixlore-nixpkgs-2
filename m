From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_testing_bcachefs: 6.1.3-unstable-2023-02-01 -> 6.3.1-unstable-2023-05-02
Date: Thu, 11 May 2023 16:20:36 +0000
Message-ID: <219446.c1544293659@nixpkgs.nixlore.dev>
In-Reply-To: <219446@nixpkgs.nixlore.dev>
References: <219446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219446#issuecomment-1544293659
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Has this been fixed?

`nixosTests.bcachefs` still doesn't pass, but it's usable nonetheless. The user has to repeat the password while mounting.
