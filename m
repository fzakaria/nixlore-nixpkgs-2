From: "0atman" <0atman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emojis do not render in `pango` based apps (Gtk, etc).
Date: Fri, 29 Aug 2025 12:41:54 +0000
Message-ID: <236671.c3236915502@nixpkgs.nixlore.dev>
In-Reply-To: <236671@nixpkgs.nixlore.dev>
References: <236671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236671#issuecomment-3236915502
X-GitHub-Login: 0atman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also started happening to me a few months ago (I started noticing emojis not rendering in zen browser), and @DorZion 's workaround fixed it!
> A workaround I found is to download manually Noto Color Emoji from Google Fonts and place it under $HOME/.local/share/fonts/.
