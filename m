From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mesa_23: init at 23.0.1
Date: Sat, 25 Mar 2023 18:44:33 +0000
Message-ID: <217883.c1483894564@nixpkgs.nixlore.dev>
In-Reply-To: <217883@nixpkgs.nixlore.dev>
References: <217883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217883#issuecomment-1483894564
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea why Github is not letting me comment on that line, but `hardware.opengl.package` is also set further down in `opengl.nix` and that should probably be removed if we're adding a real default.
