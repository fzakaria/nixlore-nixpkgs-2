From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iwd needs restart after suspending
Date: Wed, 09 Nov 2022 08:42:52 +0000
Message-ID: <186274.c1308407308@nixpkgs.nixlore.dev>
In-Reply-To: <186274@nixpkgs.nixlore.dev>
References: <186274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186274#issuecomment-1308407308
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can you still reproduce this on the `6.*` kernel?
https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?h=v6.0.7&id=8997f5c8a62760db69fd5c56116705796322c8ed landed, so it might be fixed now
