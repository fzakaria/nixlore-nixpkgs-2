From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: enable /proc/uptime support when cross-compiling
Date: Wed, 06 Jul 2022 19:52:13 +0000
Message-ID: <180173.r1030622165@nixpkgs.nixlore.dev>
In-Reply-To: <180173@nixpkgs.nixlore.dev>
References: <180173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180173#pullrequestreview-1030622165
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

buildroot (cross-compilation focused package set) also sets this https://github.com/buildroot/buildroot/blob/f414afe53d5f050cf42173d7870791013a958919/package/coreutils/coreutils.mk#L55 and other options

Reviewed-by: Artturin <Artturin@users.noreply.github.com>
