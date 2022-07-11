From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] searxng: init at unstable-2022-06-29
Date: Mon, 11 Jul 2022 07:20:49 +0000
Message-ID: <179621.c1180052928@nixpkgs.nixlore.dev>
In-Reply-To: <179621@nixpkgs.nixlore.dev>
References: <179621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179621#issuecomment-1180052928
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Kranzes, do you plan to write the service file for SearXNG?

No, there is no point. You just do `services.searx.package = pkgs.searxng`
