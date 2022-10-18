From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnome: bump extensions, expose gnome43Extensions
Date: Tue, 18 Oct 2022 11:32:55 +0000
Message-ID: <196424.c1282241046@nixpkgs.nixlore.dev>
In-Reply-To: <196424@nixpkgs.nixlore.dev>
References: <196424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196424#issuecomment-1282241046
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please squash the "add note to import in all-packages.nix" commit into "expose GNOME 43 extensions" and "handle azan-islamic-prayer-times in extensionRenames.nix" into "run update-extensions.py".

I can't judge the changes on the pop-shell extension (also, can/should both commits be squashed?), the rest looks good to me.
