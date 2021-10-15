From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua5_4: add readline support
Date: Fri, 15 Oct 2021 18:08:26 +0000
Message-ID: <107885.c944497352@nixpkgs.nixlore.dev>
In-Reply-To: <107885@nixpkgs.nixlore.dev>
References: <107885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107885#issuecomment-944497352
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

made #141785 but did not search for existing PRs 

the plat is still `linux-readline` even with `readline ? null`. do we even need a option to disable readline?
