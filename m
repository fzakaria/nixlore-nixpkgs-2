From: "Kazimazi" <Kazimazi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium and Discord doesn't use xdg-open correctly when using sway
Date: Tue, 01 Sep 2020 20:56:04 +0000
Message-ID: <96897.c685127632@nixpkgs.nixlore.dev>
In-Reply-To: <96897@nixpkgs.nixlore.dev>
References: <96897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96897#issuecomment-685127632
X-GitHub-Login: Kazimazi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Kazimazi could you give #96922 (doesn't require rebuilding Chromium, only the wrapper) a test without xdg_utils installed globally?

I'm currently rebuilding Chromium with `nix-env -f . -iA chromium`, how do I avoid the full rebuild?
