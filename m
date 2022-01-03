From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deadbeef/plugins: add the gnome-mmkeys plugin
Date: Mon, 03 Jan 2022 18:45:53 +0000
Message-ID: <153352.c1004284418@nixpkgs.nixlore.dev>
In-Reply-To: <153352@nixpkgs.nixlore.dev>
References: <153352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153352#issuecomment-1004284418
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you use GNOME Shell or other gnome-settings-daemon based desktop, it should already handle media keys by default and call corresponding MPRIS API, I think (at most you need to set it in gnome-control-center or equivalent).
