From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.layoutparser: init at 0.3.4
Date: Mon, 10 Jul 2023 10:27:34 +0000
Message-ID: <242620.c1628666572@nixpkgs.nixlore.dev>
In-Reply-To: <242620@nixpkgs.nixlore.dev>
References: <242620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242620#issuecomment-1628666572
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there is an ofborg failure on aarch64-linux, but the logs don't say anything (and I don't have a machine to test).
I would say it's okay to skip for now to enable other packages dependent on this one to be added to nixpkgs.
Let me know of course if you disagree.
