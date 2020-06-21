From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screensharing support in Wayland with Chromium/Chrome (tracking issue)
Date: Sun, 21 Jun 2020 10:14:50 +0000
Message-ID: <91218.c647108107@nixpkgs.nixlore.dev>
In-Reply-To: <91218@nixpkgs.nixlore.dev>
References: <91218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91218#issuecomment-647108107
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is not this the same as https://github.com/NixOS/nixpkgs/issues/89528#issuecomment-640086776? That should have been fixed https://github.com/NixOS/nixpkgs/pull/90039.

But if `pkgs.unstable` refers to 9480bae3370, that should already have 0.3.6: https://github.com/NixOS/nixpkgs/blob/9480bae3370/pkgs/development/libraries/pipewire/default.nix
