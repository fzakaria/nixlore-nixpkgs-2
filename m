From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: mesonFlags: specify more targetPrefix'd binaries
Date: Fri, 29 Jul 2022 05:09:55 +0000
Message-ID: <183507.c1198885672@nixpkgs.nixlore.dev>
In-Reply-To: <183507@nixpkgs.nixlore.dev>
References: <183507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183507#issuecomment-1198885672
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TODO: investigate using the env vars we already set by adding entries to 
https://github.com/mesonbuild/meson/blob/1e1dee738b7eae9e9c22601522798f4945391379/mesonbuild/envconfig.py#L114
