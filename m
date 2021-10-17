From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] linuxPackages_5_10_hardened: fix patching conflict with patchShebang
Date: Sun, 17 Oct 2021 11:54:42 +0000
Message-ID: <141681.c945100422@nixpkgs.nixlore.dev>
In-Reply-To: <141681@nixpkgs.nixlore.dev>
References: <141681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141681#issuecomment-945100422
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this unbreaks hardened kernels, it should go to master. There'll be a rebuild anyways because of the kernel bump that released today.
