From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK_THEME is not set by plasma wayland
Date: Thu, 30 Jun 2022 05:57:54 +0000
Message-ID: <155292.c1170798743@nixpkgs.nixlore.dev>
In-Reply-To: <155292@nixpkgs.nixlore.dev>
References: <155292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155292#issuecomment-1170798743
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One question: when you test a GTK app, are you running it in pure Wayland, or in XWayland? (Because in XWayland it applies Breeze correctly to me.)

Firefox is under wayland without problems.I do not know how to check for other apps

> I did do it (you can see in the screenshot).

Another troubleshoot point would be deleting files in .configh/gtk
