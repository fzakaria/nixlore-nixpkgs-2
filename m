From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to build `rls` on aarch64-darwin (commit 2da64a81)
Date: Tue, 06 Sep 2022 16:15:39 +0000
Message-ID: <190019.c1238365701@nixpkgs.nixlore.dev>
In-Reply-To: <190019@nixpkgs.nixlore.dev>
References: <190019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190019#issuecomment-1238365701
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RLS is unmaintained upstream and removed from rust at the end of the month https://blog.rust-lang.org/2022/07/01/RLS-deprecation.html so I will remove it from nixpkgs.
