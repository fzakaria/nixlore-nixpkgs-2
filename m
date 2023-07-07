From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome.mutter43:_43.6_=E2=86=92_43.7,_pantheon.g?= =?utf-8?q?ala:_7.1.0_=E2=86=92_7.1.1?=
Date: Fri, 07 Jul 2023 06:03:02 +0000
Message-ID: <242011.c1624792685@nixpkgs.nixlore.dev>
In-Reply-To: <242011@nixpkgs.nixlore.dev>
References: <242011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242011#issuecomment-1624792685
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be quite boring, the mutter43 bump only has one [wayland-specific](https://gitlab.gnome.org/GNOME/mutter/-/issues/2570) fix, and the gala bump is mainly for a [mutter44-specific](https://github.com/elementary/gala/issues/1712#issuecomment-1623422611) fix

@ofborg test pantheon
