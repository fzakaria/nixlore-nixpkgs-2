From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux/kernel/manual-config: apply randstruct patch only if < 5.19
Date: Fri, 08 Jul 2022 22:07:15 +0000
Message-ID: <180750.c1179396712@nixpkgs.nixlore.dev>
In-Reply-To: <180750@nixpkgs.nixlore.dev>
References: <180750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180750#issuecomment-1179396712
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais Having bumped linux_testing, `nix build github:matthewcroughan/nixpkgs/mc/manual-config-kernel-519#linux_testing` builds fine still.
