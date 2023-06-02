From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Linux (RISCV)
Date: Fri, 02 Jun 2023 13:48:17 +0000
Message-ID: <235526.c1573769848@nixpkgs.nixlore.dev>
In-Reply-To: <235526@nixpkgs.nixlore.dev>
References: <235526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235526#issuecomment-1573769848
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likely the same issue fixed in https://lore.kernel.org/all/20230326153412.63128-1-hi@alyssa.is/, you can try applying the linked patch.
