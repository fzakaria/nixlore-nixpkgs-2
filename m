From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.kernels.linux_5_4_hardened
Date: Sun, 21 May 2023 21:30:28 +0000
Message-ID: <233268.c1556296722@nixpkgs.nixlore.dev>
In-Reply-To: <233268@nixpkgs.nixlore.dev>
References: <233268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233268#issuecomment-1556296722
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this be the same as #232303?
Since the build failure is actually in `kernel.configfile`, not the actual kernel build.
