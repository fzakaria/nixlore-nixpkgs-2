From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustc: fix building emulated x86_64-darwin with jemalloc on aarch64-darwin
Date: Wed, 28 Sep 2022 23:29:31 +0000
Message-ID: <193403.c1261568907@nixpkgs.nixlore.dev>
In-Reply-To: <193403@nixpkgs.nixlore.dev>
References: <193403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193403#issuecomment-1261568907
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Two commits to show the difference between old and new code.

Assuming you mean "old" as in code that has previously been in the repo versus the new vaddr changes: fair, but part of me thinks it unnecessarily clutters up the commit history (why add code that isn't used in the first commit), though I'm probably just being too nitpicky.
