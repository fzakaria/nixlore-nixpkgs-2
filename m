From: "talksik" <talksik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] gst_all_1.gst-plugins-good: add missing deps for qt5Support
Date: Sat, 29 Jul 2023 20:51:25 +0000
Message-ID: <176354.c1656883328@nixpkgs.nixlore.dev>
In-Reply-To: <176354@nixpkgs.nixlore.dev>
References: <176354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176354#issuecomment-1656883328
X-GitHub-Login: talksik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey folks! I am rather new to nix. How do I make it so that I get the qt5 and qt6 support with the gst-plugins-good. I want to specifically be able to get the `qmlglsink` component so that I can use it in Qt. Having the new `qt6qmlsink` would be great too for Qt6 projects.

Here is my [nix config](https://github.com/talksik/dotfiles/blob/main/shell.nix)

Simple instructions would be really helpful as I'm not a nix expert yet. I have a feeling I can add some sort of flag somewhere, but I don't know where to start. Thank you 🙏🏾
