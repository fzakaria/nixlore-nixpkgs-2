From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: add 'wrapGAppsHook' to fix FileChooser error (see also: https://github.com/NixOS/nixpkgs/issues/111368)
Date: Fri, 22 Apr 2022 13:55:54 +0000
Message-ID: <140470.c1106542185@nixpkgs.nixlore.dev>
In-Reply-To: <140470@nixpkgs.nixlore.dev>
References: <140470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140470#issuecomment-1106542185
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can't repro the error on master `XDG_DATA_DIRS= QT_QPA_PLATFORMTHEME=gtk3 ./result/bin/keepassx`
