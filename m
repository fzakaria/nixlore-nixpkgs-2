From: "phi-gamma" <phi-gamma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Short-timed periodic freezes in Firefox
Date: Sun, 22 Aug 2021 18:33:44 +0000
Message-ID: <106018.c903311413@nixpkgs.nixlore.dev>
In-Reply-To: <106018@nixpkgs.nixlore.dev>
References: <106018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106018#issuecomment-903311413
X-GitHub-Login: phi-gamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here with Firefox Developer 85 on X11.

* GPU: ``00:02.0 VGA compatible controller: Intel Corporation Skylake GT2 [HD Graphics 520] (rev 07)``

* WM: awesomewm

* DM: GDM

* ``~/.config/mimeapps.list`` (what even is this file‽):

    [Added Associations]
    application/pdf=org.pwmt.zathura.desktop;zathura.desktop;
