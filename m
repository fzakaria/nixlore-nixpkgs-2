From: "muni-corn" <muni-corn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdenlive segfaults
Date: Thu, 24 Mar 2022 04:49:12 +0000
Message-ID: <145198.c1077098029@nixpkgs.nixlore.dev>
In-Reply-To: <145198@nixpkgs.nixlore.dev>
References: <145198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145198#issuecomment-1077098029
X-GitHub-Login: muni-corn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here, but barely any output at all, Any ideas yet?

```
[nix-shell:~]$ kdenlive

(kdenlive:1894441): Gtk-WARNING **: 23:45:26.381: Unable to locate theme engine in module_path: "adwaita",

(kdenlive:1894441): Gtk-WARNING **: 23:45:26.389: Unable to locate theme engine in module_path: "adwaita",
Segmentation fault (core dumped)
```
