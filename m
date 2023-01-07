From: "WizardUli" <WizardUli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox fails to load cursors on Wayland
Date: Sat, 07 Jan 2023 12:14:04 +0000
Message-ID: <207339.c1374461115@nixpkgs.nixlore.dev>
In-Reply-To: <207339@nixpkgs.nixlore.dev>
References: <207339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207339#issuecomment-1374461115
X-GitHub-Login: WizardUli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not use or have any of `~/.icons`, `~/.config/icons`, ~/.local/share/icons` and I do not care about cursor theme at all and still have this problem.

@jordanisaacs Could you provide a specifc example what should go to the _XDG_DATA_DIRS_ and how you achieve it please? (Is there a convenient NixOS/home-manager for that? Or do you use something like `environment.loginShellInit`.) Thanks.
