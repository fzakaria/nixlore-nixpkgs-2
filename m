From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appmenu-gtk-module: init at 0.7.6
Date: Thu, 27 Aug 2020 00:24:15 +0000
Message-ID: <95412.c681190842@nixpkgs.nixlore.dev>
In-Reply-To: <95412@nixpkgs.nixlore.dev>
References: <95412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95412#issuecomment-681190842
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We use `GTK_PATH` environment variable for both GTK 2 and GTK 3. @worldofpeace do you remember how does GTK choose matching version of modules?

I think it's `GTK_MODULES` for both and just gtk3 is `GTK3_MODULES`.
