From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-color-manager 3.32.0 fails to cross compile on build x86_64 host aarch64-multi
Date: Sun, 08 Oct 2023 17:49:42 +0000
Message-ID: <259760.c1752116278@nixpkgs.nixlore.dev>
In-Reply-To: <259760@nixpkgs.nixlore.dev>
References: <259760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259760#issuecomment-1752116278
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

glib needs to be added to nativeBuildInputs
