From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: appimage-run: Could not initialize GLX (only in 21.11)
Date: Wed, 28 Jun 2023 13:41:54 +0000
Message-ID: <148377.c1611437846@nixpkgs.nixlore.dev>
In-Reply-To: <148377@nixpkgs.nixlore.dev>
References: <148377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148377#issuecomment-1611437846
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this issue still happening on 23.05 ? @fusetim @byrongibson ?

I'm getting a similar issue with another package `openshot-qt` under Wayland using `QT_QPA_PLATFORM="xcb"` to launch it, but it's probably another issue, unrelated to this one.

I'm using Nix under ArchLinux
