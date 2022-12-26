From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: add missing libXdamage
Date: Mon, 26 Dec 2022 16:36:52 +0000
Message-ID: <207821.c1365278436@nixpkgs.nixlore.dev>
In-Reply-To: <207821@nixpkgs.nixlore.dev>
References: <207821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207821#issuecomment-1365278436
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, I wish they would use `feature` option type.

Might as well add `libXfixes`: https://gitlab.gnome.org/GNOME/gtk/-/blob/gtk-3-24/meson.build#L577
