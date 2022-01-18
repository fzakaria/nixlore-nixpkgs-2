From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: set meta.mainProgram
Date: Tue, 18 Jan 2022 21:59:34 +0000
Message-ID: <155488.c1015872282@nixpkgs.nixlore.dev>
In-Reply-To: <155488@nixpkgs.nixlore.dev>
References: <155488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155488#issuecomment-1015872282
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed: 
```
nix run .\#rstudio-server
Usage: rstudio-server {status|start|stop|restart|test-config|verify-installation|suspend-session|suspend-all|force-suspend-session|force-suspend-all|kill-session|kill-all|offline|online|active-sessions|version}
```
