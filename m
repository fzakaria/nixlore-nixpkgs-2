From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapQtAppsHook: wrap binaries in all outputs
Date: Fri, 04 Jun 2021 00:49:44 +0000
Message-ID: <92710.c854276794@nixpkgs.nixlore.dev>
In-Reply-To: <92710@nixpkgs.nixlore.dev>
References: <92710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92710#issuecomment-854276794
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, maybe it's working for me because I have `qt5.qttools.dev` in my `environment.systemPackages`, which I believe I might have originally added as a workaround. I'll try removing that later and see if I can reproduce the problem.
