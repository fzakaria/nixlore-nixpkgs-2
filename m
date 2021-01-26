From: "RPGHank" <RPGHank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Session Crashes with Auto-Login
Date: Tue, 26 Jan 2021 12:21:19 +0000
Message-ID: <103746.c767507423@nixpkgs.nixlore.dev>
In-Reply-To: <103746@nixpkgs.nixlore.dev>
References: <103746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103746#issuecomment-767507423
X-GitHub-Login: RPGHank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While not ideal setting `services.xserver.displayManager.gdm.autoLogin.delay = 1;` worked well enough for me for now
