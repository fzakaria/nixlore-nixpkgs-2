From: "yurkobb" <yurkobb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: doesn't display # or ' anymore
Date: Tue, 04 Aug 2020 15:41:44 +0000
Message-ID: <94628.c668672269@nixpkgs.nixlore.dev>
In-Reply-To: <94628@nixpkgs.nixlore.dev>
References: <94628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94628#issuecomment-668672269
X-GitHub-Login: yurkobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did another test - deleted `~/.cache/fontconfig/`, `~/.gtkrc-2.0` and `~/.config/gtk-3.0/settings.ini`, things went back to normal. Closing for now.
