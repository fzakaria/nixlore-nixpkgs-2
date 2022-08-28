From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: only apply raspberry pi patches to raspberry pi builds
Date: Sun, 28 Aug 2022 06:03:34 +0000
Message-ID: <146634.c1229383674@nixpkgs.nixlore.dev>
In-Reply-To: <146634@nixpkgs.nixlore.dev>
References: <146634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146634#issuecomment-1229383674
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the function is called buildUboot and not buildPiUboot I appreciate the PR. The interface to not allow to disable the patches.
Could you please rebase the PR?
