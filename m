From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libadwaita: 1.2.2 -> 1.2.3
Date: Mon, 06 Mar 2023 08:29:07 +0000
Message-ID: <219532.c1455697386@nixpkgs.nixlore.dev>
In-Reply-To: <219532@nixpkgs.nixlore.dev>
References: <219532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219532#issuecomment-1455697386
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 54 packages failed to build:

Weird, the diff and the [libversion](https://gitlab.gnome.org/GNOME/libadwaita/-/blob/be4601489607da1e231f6d594a816dfd0a9da120/meson.build#L32) tells me this update shouldn't break things, any logs?

@ofborg test gnome
