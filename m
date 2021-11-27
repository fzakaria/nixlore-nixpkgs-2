From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2: switch to release tarball & fix cross shebang
Date: Sat, 27 Nov 2021 03:29:56 +0000
Message-ID: <147560.c980494530@nixpkgs.nixlore.dev>
In-Reply-To: <147560@nixpkgs.nixlore.dev>
References: <147560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147560#issuecomment-980494530
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

grub was switched to the vcs source in 2014, should probably be safe to switch it back now. 1f460e00efb99a1450f5b5806d68ff6633641ad8
and those were snapshots instead of releases
