From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-08-16
Date: Sun, 21 Aug 2022 18:51:25 +0000
Message-ID: <186941.c1221601016@nixpkgs.nixlore.dev>
In-Reply-To: <186941@nixpkgs.nixlore.dev>
References: <186941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186941#issuecomment-1221601016
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gnome-books` [broke](https://hydra.nixos.org/build/188046577) after meson update, similarly to https://gitlab.gnome.org/Archive/gnome-books/-/merge_requests/62 &ndash; but now the upstream project seems officially dead/archived.  @jtojnar: so we remove the package from nixpkgs?
