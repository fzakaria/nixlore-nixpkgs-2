From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astroid: patch to fix missing icon bug
Date: Sat, 30 Jul 2022 13:54:11 +0000
Message-ID: <175980.c1200161936@nixpkgs.nixlore.dev>
In-Reply-To: <175980@nixpkgs.nixlore.dev>
References: <175980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175980#issuecomment-1200161936
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we merge this? Astroid is unusable without it.
Also after applying this patch, I had to modify `~/.config/gtk-*/settings.ini`, I'm not sure how, but those files were referencing `candy-icons`, so I changed them to `breeze-dark` which i have installed instead.
