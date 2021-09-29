From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neofetch: apply patch to fix neofetch returning wrong icon theme
Date: Wed, 29 Sep 2021 12:26:06 +0000
Message-ID: <139886.c930127404@nixpkgs.nixlore.dev>
In-Reply-To: <139886@nixpkgs.nixlore.dev>
References: <139886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139886#issuecomment-930127404
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Good point. I've update it.

Awesome! I'll also note that the issue manifested in both the reported GTK3 theme and icon theme for me, so I imagine any gsettings in dconf were being missed by neofetch
