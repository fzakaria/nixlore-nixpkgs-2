From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] indicator-sound-switcher: init at 2.3.6
Date: Fri, 10 Dec 2021 22:52:43 +0000
Message-ID: <147413.rc767031193@nixpkgs.nixlore.dev>
In-Reply-To: <147413.patch.6b4687595a71@nixpkgs.nixlore.dev>
References: <147413@nixpkgs.nixlore.dev> <147413.patch.6b4687595a71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147413#discussion_r767031193
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/indicator-sound-switcher/default.nix b/pkgs/applications/audio/indicator-sound-switcher/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +, libayatana-appindicator-gtk3
> +, libpulseaudio
> +, keybinder3
> +, gdk-pixbuf
> +}:
> +
> +let
> +in

```suggestion
```
