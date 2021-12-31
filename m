From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gtk settings not respected in plasma wayland session
Date: Fri, 31 Dec 2021 16:26:32 +0000
Message-ID: <152914.c1003412739@nixpkgs.nixlore.dev>
In-Reply-To: <152914@nixpkgs.nixlore.dev>
References: <152914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152914#issuecomment-1003412739
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then that sounds like Breeze bug. Not sure how well it supports GTK 4 and libadwaita since the [repo](https://invent.kde.org/plasma/breeze-gtk) only lists GTK 2 and 3 (even though there is `src/gtk4` directory).
