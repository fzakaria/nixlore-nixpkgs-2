From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-obfuscate: 0.0.4 -> 0.0.7
Date: Tue, 31 May 2022 14:34:33 +0000
Message-ID: <175609.c1142218541@nixpkgs.nixlore.dev>
In-Reply-To: <175609@nixpkgs.nixlore.dev>
References: <175609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175609#issuecomment-1142218541
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/World/obfuscate/-/commit/828eacfaa18f9835bd60f0264992268908c4e1fd
We can probably switch to `wrapGAppsHook4` with this change so we don't need to pull in gtk3 by `wrapGAppsHook`
