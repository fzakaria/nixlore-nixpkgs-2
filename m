From: "balazs-lengyel" <balazs-lengyel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: add 'wrapGAppsHook' to fix FileChooser error (see also: https://github.com/NixOS/nixpkgs/issues/111368)
Date: Tue, 05 Oct 2021 07:36:37 +0000
Message-ID: <140470.c934146924@nixpkgs.nixlore.dev>
In-Reply-To: <140470@nixpkgs.nixlore.dev>
References: <140470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140470#issuecomment-934146924
X-GitHub-Login: balazs-lengyel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turion keepassxc crashes on selecting the location for the new DB file under a fresh nixos+gnome install.
