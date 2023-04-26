From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: System can not shut down with Plasma on Wayland
Date: Wed, 26 Apr 2023 17:27:39 +0000
Message-ID: <228045.c1523797685@nixpkgs.nixlore.dev>
In-Reply-To: <228045@nixpkgs.nixlore.dev>
References: <228045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228045#issuecomment-1523797685
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this happen if you instead start Plasma from a TTY (`startplasma-wayland`)?

If not, then it's probably https://bugs.kde.org/show_bug.cgi?id=445449.
