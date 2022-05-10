From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: switch to meson
Date: Tue, 10 May 2022 20:26:03 +0000
Message-ID: <158536.c1122827615@nixpkgs.nixlore.dev>
In-Reply-To: <158536@nixpkgs.nixlore.dev>
References: <158536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158536#issuecomment-1122827615
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The merge conflict is trivial (just `src` and `version`). Also note that the Meson support is not part of Godot, only Jussi’s fork:
https://nibblestew.blogspot.com/2022/02/converting-godot-game-engine-to-meson.html
