From: "guttermonk" <guttermonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow unlocking of keyring from greetd
Date: Thu, 05 Jun 2025 01:04:57 +0000
Message-ID: <246197.c2942365345@nixpkgs.nixlore.dev>
In-Reply-To: <246197@nixpkgs.nixlore.dev>
References: <246197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246197#issuecomment-2942365345
X-GitHub-Login: guttermonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's [a thread](https://discourse.nixos.org/t/login-keyring-did-not-get-unlocked-hyprland/40869/25) going where a user reported that it was working using the config I posted, but it's still only working intermittently for me.

I'm currently having to type my password in 2-3 times from boot. Ideally, I would just type it in once for LUKS but it [looks like](https://discourse.nixos.org/t/automatically-unlocking-the-gnome-keyring-using-luks-key-with-greetd-and-hyprland/54260/5) that dream is a ways off for Hyprland/greetd.
