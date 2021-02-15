From: "jD91mZM2" <jD91mZM2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg user directories not working by default
Date: Mon, 15 Feb 2021 15:01:17 +0000
Message-ID: <95276.c779276971@nixpkgs.nixlore.dev>
In-Reply-To: <95276@nixpkgs.nixlore.dev>
References: <95276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95276#issuecomment-779276971
X-GitHub-Login: jD91mZM2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Wait, I can't seem to find such a desktop file... `dex -ad` returns an empty directory, seems to not be in any `$XDG_CONFIG_DIRS/autostart` directory either. Do I need to install xdg-user-dirs?~~

Aha, I need to install `xdg-user-dirs`. Sorry, I'm an idiot.
