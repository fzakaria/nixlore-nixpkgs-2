From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add ProxySettings for Nginx Reverse Proxy
Date: Wed, 18 Jan 2023 19:56:59 +0000
Message-ID: <211247.c1387692993@nixpkgs.nixlore.dev>
In-Reply-To: <211247@nixpkgs.nixlore.dev>
References: <211247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211247#issuecomment-1387692993
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In NixOS most services do not handle the Nginx configuration and let the end user set up the reverse-proxy by themselves, potentially following the instructions from the upstream project. 
You may want to add documentation in the [NixOS wiki](https://nixos.wiki/wiki/Hydra) or the [Hydra docs](https://nixos.org/hydra/manual/). I think the best course of action for this PR would be to close it.
