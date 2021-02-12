From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2: fix cross-compilation
Date: Fri, 12 Feb 2021 09:02:08 +0000
Message-ID: <112857.c778068978@nixpkgs.nixlore.dev>
In-Reply-To: <112857@nixpkgs.nixlore.dev>
References: <112857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112857#issuecomment-778068978
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Actually the test failure is not spurious: it's the nixos test vm which fails to download some sources when it runs nixos-install without network).
