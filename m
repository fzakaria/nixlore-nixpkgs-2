From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootQemuRiscv64Smode: Fix build with binutils 2.38
Date: Mon, 09 May 2022 01:11:24 +0000
Message-ID: <172049.c1120531920@nixpkgs.nixlore.dev>
In-Reply-To: <172049@nixpkgs.nixlore.dev>
References: <172049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172049#issuecomment-1120531920
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's strange. This should not be required as we have bumped gcc to 11 for riscv. Would you please try building again without the patch.
