From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libseccomp: disable RISC-V 32bit architecture
Date: Wed, 26 Aug 2020 09:52:06 +0000
Message-ID: <96337.r475332215@nixpkgs.nixlore.dev>
In-Reply-To: <96337@nixpkgs.nixlore.dev>
References: <96337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96337#pullrequestreview-475332215
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks.
Unfortunately they have only added riscv64 support:
- https://github.com/seccomp/libseccomp/blob/5cd9059618a0810ee47c21e6b44c5a876b75e23d/src/arch-riscv64.c
- https://github.com/seccomp/libseccomp/releases/tag/v2.5.0

Reviewed-by: JohnAZoidberg <JohnAZoidberg@users.noreply.github.com>
