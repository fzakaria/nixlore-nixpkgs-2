From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape: add option for extra python packages
Date: Mon, 03 May 2021 21:34:48 +0000
Message-ID: <100565.c831550250@nixpkgs.nixlore.dev>
In-Reply-To: <100565@nixpkgs.nixlore.dev>
References: <100565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100565#issuecomment-831550250
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PyGI is in python3.pkgs.pygobject3. It will require properly set environment to run: https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-hooks-gobject-introspection
