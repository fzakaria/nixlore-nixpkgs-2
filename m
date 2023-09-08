From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenvBootstrapTools: Bundle all *.o files from libc
Date: Fri, 08 Sep 2023 18:34:47 +0000
Message-ID: <253760.c1712076675@nixpkgs.nixlore.dev>
In-Reply-To: <253760@nixpkgs.nixlore.dev>
References: <253760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253760#issuecomment-1712076675
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should **not** have been merged without the associated bootstrap tarball updates. The process was not followed, and I am reverting this.

As far as I understand it we have to wait for a channel update to get the new files and then update the bootstrap-files, that is why I merged it.
