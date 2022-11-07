From: "Smona" <Smona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eww: add gdk-pixbuf dependency
Date: Mon, 07 Nov 2022 19:09:16 +0000
Message-ID: <199983.c1306064595@nixpkgs.nixlore.dev>
In-Reply-To: <199983@nixpkgs.nixlore.dev>
References: <199983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199983#issuecomment-1306064595
X-GitHub-Login: Smona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!! I think gdk-pixbuf is usually present due to gnome or other installed packages, but I had my widgets break after a `nix-collect-garbage`, so i think it's worth having here :)
