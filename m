From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 1password-gui: fix crash opening file selector
Date: Sat, 24 Sep 2022 10:27:41 +0000
Message-ID: <192370.c1256934055@nixpkgs.nixlore.dev>
In-Reply-To: <192370@nixpkgs.nixlore.dev>
References: <192370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192370#issuecomment-1256934055
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using i3wm with x11, so maybe x11 vs sway is the relevant difference here?
As gtk has glib as dependency and it works without full gtk - sounds good :)
