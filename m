From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.modules.config.qt5: provide the possibility of using QT_QPA_PLATFORMTHEME="kde"
Date: Mon, 04 Jul 2022 19:23:14 +0000
Message-ID: <180131.c1174143533@nixpkgs.nixlore.dev>
In-Reply-To: <180131@nixpkgs.nixlore.dev>
References: <180131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180131#issuecomment-1174143533
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not exactly your bug, but we should remove `programs.qt5ct` and integrate it with `qt5` configs instead.
