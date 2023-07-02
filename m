From: "LegitCamper" <LegitCamper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to launch on unstable
Date: Sun, 02 Jul 2023 22:27:59 +0000
Message-ID: <238101.c1616876602@nixpkgs.nixlore.dev>
In-Reply-To: <238101@nixpkgs.nixlore.dev>
References: <238101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238101#issuecomment-1616876602
X-GitHub-Login: LegitCamper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am experiencing a similar issue just after the "loading user data" screen I am greeted with a black box that does nothing.  My log shows the same thing. I am also using the hyprland flake.
> 
> ```
> (process:57874): GLib-GObject-CRITICAL **: 02:41:10.794: g_object_unref: assertion 'G_IS_OBJECT (object)' failed
> ```
edit: after killing my xdg portals mine just sits on the "loading user data" seemingly forever
