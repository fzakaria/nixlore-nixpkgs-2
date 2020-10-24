From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pantheon.wingpannel-applications-menu: applications not reloaded when installed
Date: Sat, 24 Oct 2020 14:33:20 +0000
Message-ID: <101527.c715923548@nixpkgs.nixlore.dev>
In-Reply-To: <101527@nixpkgs.nixlore.dev>
References: <101527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101527#issuecomment-715923548
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @kirelagin, thanks for your report. I actually have also noticed this came to identical conclusions, it's just I forgot to report it (I think). It's also not just using `nix profile` `nix-env`, but also if you used `systemPackages`. I can't remember if it was a change needed in applications-menu, or if it was lower down... Regardless of that I'm a member of Pantheon upstream and they're very responsive to the patches I make.
