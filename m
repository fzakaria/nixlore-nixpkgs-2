From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tangram: init at 1.3.1
Date: Sun, 18 Oct 2020 02:22:42 +0000
Message-ID: <100912.c711107031@nixpkgs.nixlore.dev>
In-Reply-To: <100912@nixpkgs.nixlore.dev>
References: <100912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100912#issuecomment-711107031
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to run it using `result/bin/re.sonny.Tangram`. And that you will need to fix using something like

https://github.com/NixOS/nixpkgs/blob/1315c20bf15b343fa737fc64dfe860b1fea065f8/pkgs/desktops/gnome-3/apps/gnome-characters/default.nix#L57-L69
