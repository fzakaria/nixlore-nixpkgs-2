From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome Screen Autorotate not working after a recent upgrade
Date: Wed, 30 Mar 2022 16:51:13 +0000
Message-ID: <166438.c1083382256@nixpkgs.nixlore.dev>
In-Reply-To: <166438@nixpkgs.nixlore.dev>
References: <166438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166438#issuecomment-1083382256
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. You effectively upgraded to GNOME 42, and the extension does not support it yet. Therefore, I think this is an upstream issue: https://github.com/kosmospredanie/gnome-shell-extension-screen-autorotate/issues/7
