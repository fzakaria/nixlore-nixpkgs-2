From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Tue, 31 Oct 2023 20:54:40 +0000
Message-ID: <258614.c1788021803@nixpkgs.nixlore.dev>
In-Reply-To: <258614@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#issuecomment-1788021803
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps a better way to have the commits would be to have a commit which lands the fixed llvmPackages_git, and then a commit which copies that to llvmPackages_17. @RossComputerGuy are you able to do that, or if not do you mind if someone else does it on your behalf (preserving your authorship of the commit of course).
