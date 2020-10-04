From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Drop telepathy dependencies from GNOME
Date: Sun, 04 Oct 2020 05:14:11 +0000
Message-ID: <99531.c703204016@nixpkgs.nixlore.dev>
In-Reply-To: <99531@nixpkgs.nixlore.dev>
References: <99531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99531#issuecomment-703204016
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is the code https://gitlab.gnome.org/GNOME/gnome-shell/-/blob/master/js/ui/components/telepathyClient.js#L6. I guess if we just do an impure thing in the telepathy module :grin:
