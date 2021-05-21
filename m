From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgudev: support cross-compilation by disabling introspection and vala
Date: Fri, 21 May 2021 23:41:00 +0000
Message-ID: <123936.c846310941@nixpkgs.nixlore.dev>
In-Reply-To: <123936@nixpkgs.nixlore.dev>
References: <123936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123936#issuecomment-846310941
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123936` at 7f6f24fa run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  559 packages marked as broken and skipped:

- aqemu
- gimpPlugins.exposureBlend
- gimpPlugins.texturize
- glimpsePlugins.exposureBlend
- glimpsePlugins.texturize
- gnome.gnome-documents
- goldendict
- googleearth-pro
- hplipWithPlugin_3_18_5
- hplip_3_18_5
- ...

  2113 packages skipped due to time constraints:

- AusweisApp2
- OSCAR
- Sylk
- adapta-gtk-theme
- adwaita-qt
- ahoviewer
- aj-snapshot
- ajour
- alarm-clock-applet
- albert
- ...

  6 packages built successfully:

- libgudev (gnome.libgudev)
- libinput
- libmanette
- libmbim
- libqmi
- libwacom
