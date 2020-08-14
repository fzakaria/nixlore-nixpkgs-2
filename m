From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg user directories not working by default
Date: Fri, 14 Aug 2020 18:24:51 +0000
Message-ID: <95276.c674204655@nixpkgs.nixlore.dev>
In-Reply-To: <95276@nixpkgs.nixlore.dev>
References: <95276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95276#issuecomment-674204655
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think WM users should make sure their sessions support XDG autostart as described in https://wiki.archlinux.org/index.php/XDG_Autostart. I would rather not add custom services as to not increase maintenance costs and avoid possible conflict with autostart file.
