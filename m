From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.libglvnd: fails to build. libtool func__fatal_error command not found
Date: Mon, 01 Apr 2024 15:54:30 +0000
Message-ID: <157665.c2030042327@nixpkgs.nixlore.dev>
In-Reply-To: <157665@nixpkgs.nixlore.dev>
References: <157665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157665#issuecomment-2030042327
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `libglvnd` has `pkgsStatic` marked as `badPlatform` by now, I guess we can close this.
