From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Openproject
Date: Sun, 18 Aug 2024 14:59:41 +0000
Message-ID: <191159.c2295291413@nixpkgs.nixlore.dev>
In-Reply-To: <191159@nixpkgs.nixlore.dev>
References: <191159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191159#issuecomment-2295291413
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've forked your flake and based some work on that, @b12f: https://github.com/bendlas/openproject-nix

The ruby build seems to work now, now working on the angular build ...

**EDIT1** frontend build works, continuing with start scripts (web, ...)
**EDIT2** I'm able to start the web app + background services, added nixos module to flake
