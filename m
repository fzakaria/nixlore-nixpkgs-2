From: "nanonyme" <nanonyme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Buildstream (1 and 2)
Date: Tue, 08 Aug 2023 19:44:53 +0000
Message-ID: <248000.c1670210833@nixpkgs.nixlore.dev>
In-Reply-To: <248000@nixpkgs.nixlore.dev>
References: <248000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248000#issuecomment-1670210833
X-GitHub-Login: nanonyme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this implies shipping buildbox stack
* buildbox-common
* buildbox-casd
* buildbox-fuse (technically optional but highly recommended for maximum reproducibility of builds and staging performance reasons)
* buildbox-run-bubblewrap
