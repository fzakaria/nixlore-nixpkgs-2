From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate waf issues
Date: Fri, 06 Oct 2023 01:57:22 +0000
Message-ID: <248425.c1749882926@nixpkgs.nixlore.dev>
In-Reply-To: <248425@nixpkgs.nixlore.dev>
References: <248425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248425#issuecomment-1749882926
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's likely that all packages which vendor waflib (unless newer versions of it have fixed the issue) are broken.
