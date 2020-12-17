From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zettlr: 1.7.5 -> 1.8.7
Date: Thu, 17 Dec 2020 01:19:29 +0000
Message-ID: <106074.c747141994@nixpkgs.nixlore.dev>
In-Reply-To: <106074@nixpkgs.nixlore.dev>
References: <106074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106074#issuecomment-747141994
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like adding the needed font to `extraPackages` is necessary… I've force pushed a solution, but I don't really like it and there is probably a better way to do this, but I don't really know anything about appimage and appimage tools in nixpkgs…
