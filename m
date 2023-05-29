From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: update to latest
Date: Mon, 29 May 2023 00:49:41 +0000
Message-ID: <234332.c1566336434@nixpkgs.nixlore.dev>
In-Reply-To: <234332@nixpkgs.nixlore.dev>
References: <234332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234332#issuecomment-1566336434
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ixxie @cstrahan I'm going to merge for now, but the failures appear to be only due to the jupyterhub failure. It looks like a sqlalchemy failrure in a test, but I didn't investigate.
Feel free to ping me if you have any PRs for a fix.
