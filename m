From: "carlthome" <carlthome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug: gnomeExtensions.extension-list - GLib.FileError
Date: Sat, 12 Aug 2023 12:36:54 +0000
Message-ID: <228504.c1675894192@nixpkgs.nixlore.dev>
In-Reply-To: <228504@nixpkgs.nixlore.dev>
References: <228504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228504#issuecomment-1675894192
X-GitHub-Login: carlthome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I personally recommend you to simply overlay the gnomeExtensions attribute in your configuration with an unstable channel.

Bit of a nixpkgs noob here, but how would one go about doing that with a flake?

Looking to get VS Code dark/light theme settings follow GNOME and need Night Theme Switcher as workaround until https://github.com/microsoft/vscode/issues/146999 and https://github.com/electron/electron/issues/33635 is fixed.
