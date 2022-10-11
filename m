From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Plasma 5.26.0, KDE Frameworks 5.99
Date: Tue, 11 Oct 2022 13:04:16 +0000
Message-ID: <191357.rc992300311@nixpkgs.nixlore.dev>
In-Reply-To: <191357.patch.eb7e4115061f@nixpkgs.nixlore.dev>
References: <191357@nixpkgs.nixlore.dev> <191357.patch.eb7e4115061f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191357#discussion_r992300311
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/kwin/default.nix b/pkgs/desktops/plasma-5/kwin/default.nix
> @@ -23,18 +64,60 @@ mkDerivation {
> [...]
> +    kscreenlocker
> +    kservice
> +    kwayland
> +    kwidgetsaddons
> +    kwindowsystem
> +    kxmlgui
> +    plasma-framework
> +    libqaccessibilityclient

```suggestion
```
