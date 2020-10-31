From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aarch64: gtk+3 dependency cairo-xlib not found
Date: Sat, 31 Oct 2020 00:53:22 +0000
Message-ID: <102137.c719859922@nixpkgs.nixlore.dev>
In-Reply-To: <102137@nixpkgs.nixlore.dev>
References: <102137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102137#issuecomment-719859922
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace Gtk+3 gets brought in even if I deselect gnome completely... So this is blocking my entire setup, on both 19.03 and "staging".

Yeah, that was mostly a note to myself as a  gnome maintainer. You have gtk3 firstly because of lightdm and also I think xfce
