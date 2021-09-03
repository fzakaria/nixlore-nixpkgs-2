From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode,vscodium: fix moving files to the trash
Date: Fri, 03 Sep 2021 13:38:06 +0000
Message-ID: <136580.c912547121@nixpkgs.nixlore.dev>
In-Reply-To: <136580@nixpkgs.nixlore.dev>
References: <136580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136580#issuecomment-912547121
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will this add a lot of new dependencies on a Plasma/non-Gnome desktop? If yes, this should be option-gated, since file deletion works on Plasma/KDE.
