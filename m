From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-desktop-portal-xapp: init at 1.0.0
Date: Sun, 28 May 2023 02:22:55 +0000
Message-ID: <234231.c1565806612@nixpkgs.nixlore.dev>
In-Reply-To: <234231@nixpkgs.nixlore.dev>
References: <234231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234231#issuecomment-1565806612
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I imagine we still want to keep cinnamon-desktop even with https://github.com/linuxmint/xdg-desktop-portal-xapp/commit/5130d36ff670a53ae0d23cab238496b5c04b95b0 for wrapGAppsHook to pick up stuff for `org.cinnamon.desktop.background` schema :thinking: 

@ofborg test cinnamon
