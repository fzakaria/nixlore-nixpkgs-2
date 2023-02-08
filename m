From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk-layer-shell: fix cross compilation
Date: Wed, 08 Feb 2023 02:58:31 +0000
Message-ID: <211502.c1421910820@nixpkgs.nixlore.dev>
In-Reply-To: <211502@nixpkgs.nixlore.dev>
References: <211502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211502#issuecomment-1421910820
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin build fails

```
meson.build:15:0: ERROR: Dependency "wayland-client" not found, tried pkgconfig and framework
```
