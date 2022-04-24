From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wezterm fails to boot
Date: Sun, 24 Apr 2022 22:14:13 +0000
Message-ID: <169998.c1107928211@nixpkgs.nixlore.dev>
In-Reply-To: <169998@nixpkgs.nixlore.dev>
References: <169998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169998#issuecomment-1107928211
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``/run/opengl-driver/`` is pretty impure and needs a restart to be up to date. Similar to #80936
