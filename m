From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wxGTK30-gtk2,wxGTK30-gtk3: add missing buildInput on Darwin
Date: Thu, 16 Jun 2022 17:39:58 +0000
Message-ID: <177827.c1157956032@nixpkgs.nixlore.dev>
In-Reply-To: <177827@nixpkgs.nixlore.dev>
References: <177827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177827#issuecomment-1157956032
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 177827` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- amule
- amule-daemon
- amule-gui
- bochs

  11 packages built:

- perl532Packages.AlienWxWidgets
- perl532Packages.Wx
- perl532Packages.WxGLCanvas
- perl534Packages.AlienWxWidgets
- perl534Packages.Wx
- perl534Packages.WxGLCanvas
- spek
- wxGTK30 (wxGTK30-gtk2)
- wxGTK30-gtk3
- wxSVG
- wxsqliteplus
