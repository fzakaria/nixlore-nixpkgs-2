From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scan-build from libclang unable to find ccc-analyzer
Date: Sun, 19 Dec 2021 23:02:37 +0000
Message-ID: <151367.c997477818@nixpkgs.nixlore.dev>
In-Reply-To: <151367@nixpkgs.nixlore.dev>
References: <151367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151367#issuecomment-997477818
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The llvm code build system is quite convoluted. Otherwise we could have just disabled scan-build from `libclang` build.
