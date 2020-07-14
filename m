From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sweethome3d: improve performance by enabling OpenGL for java2d
Date: Tue, 14 Jul 2020 09:50:21 +0000
Message-ID: <93075.c658086465@nixpkgs.nixlore.dev>
In-Reply-To: <93075@nixpkgs.nixlore.dev>
References: <93075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93075#issuecomment-658086465
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tested

Thanks! (btw, I'm curious: do you also have to prepend `MESA_GL_VERSION_OVERRIDE=2.1` for the application to start? I'm not sure that's needed just for me locally or for all sweethome3d@nix users)
