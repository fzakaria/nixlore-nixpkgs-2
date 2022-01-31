From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nautilus-open-any-terminal: init at 0.2.15
Date: Mon, 31 Jan 2022 19:07:33 +0000
Message-ID: <157555.c1026111596@nixpkgs.nixlore.dev>
In-Reply-To: <157555@nixpkgs.nixlore.dev>
References: <157555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157555#issuecomment-1026111596
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `pkgs/desktops/gnome/extensions` folder is for Gnome shell extensions specifically. As far as I can tell, this is not a Gnome extension. Therefore, it is misplaced here. This also explains your issues with UUIDs.
