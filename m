From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_{7-12}.compiler-rt: install resource files to DATADIR
Date: Sat, 15 May 2021 15:06:51 +0000
Message-ID: <123103.c841677135@nixpkgs.nixlore.dev>
In-Reply-To: <123103@nixpkgs.nixlore.dev>
References: <123103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123103#issuecomment-841677135
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For linux, this only causes ~600 rebuilds `[53/84/617 built ....`. I'm fine with merging it assuming that it address the chromium issue.
