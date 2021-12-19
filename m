From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] index-fm: fix pname
Date: Sun, 19 Dec 2021 22:36:43 +0000
Message-ID: <151259.c997474012@nixpkgs.nixlore.dev>
In-Reply-To: <151259@nixpkgs.nixlore.dev>
References: <151259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151259#issuecomment-997474012
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what upstream calls the package as well when packaging: https://aur.archlinux.org/packages/index-fm-git/ (this AUR packages is linked from the homepage). I think it would be confusing if attribute != package name here.
