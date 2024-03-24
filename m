From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate usage of OpenGL utilties and NixOS options.
Date: Sun, 24 Mar 2024 16:47:38 +0000
Message-ID: <141803.c2016866436@nixpkgs.nixlore.dev>
In-Reply-To: <141803@nixpkgs.nixlore.dev>
References: <141803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141803#issuecomment-2016866436
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think @infinisil was more concerned with it being placed under `/run/current-system/` rather than some other directory in `/run/` because `/run/current-system/` is very much NixOS-specific while the current `/run/opengl-driver/` is not.
