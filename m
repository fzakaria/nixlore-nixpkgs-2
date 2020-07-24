From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkbashisms: Remove. Available in debian-devscripts
Date: Fri, 24 Jul 2020 19:38:57 +0000
Message-ID: <93665.c663701026@nixpkgs.nixlore.dev>
In-Reply-To: <93665@nixpkgs.nixlore.dev>
References: <93665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93665#issuecomment-663701026
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this package is widely used, or there would be more complaints or PRs about it emitting 31 lines of warnings about its own perl syntax before doing its real job and emitting similar-looking warnings about shell syntax in the shell scripts it is invoked on.
