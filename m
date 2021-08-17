From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: add config option for multiple configurations
Date: Tue, 17 Aug 2021 23:21:39 +0000
Message-ID: <134384.c900695238@nixpkgs.nixlore.dev>
In-Reply-To: <134384@nixpkgs.nixlore.dev>
References: <134384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134384#issuecomment-900695238
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I understand a bit more. There is an `extraConfig` escape hatch for everything that can't be put in the configuration.
I'm open to structuring a module, just don't know which options could be/should be structured.
