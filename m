From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [gnome] endeavour: rename from gnome.gnome-todo, unstable-2022-06-12 -> 42.0
Date: Thu, 04 Aug 2022 10:39:43 +0000
Message-ID: <179141.c1205081713@nixpkgs.nixlore.dev>
In-Reply-To: <179141@nixpkgs.nixlore.dev>
References: <179141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179141#issuecomment-1205081713
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weirdly, it fails to build for me locally with:

> Dependency libadwaita-1 found: NO found 1.1.2 but need: '>= 1.2.alpha'

Even though it builds fine on ofborg.
