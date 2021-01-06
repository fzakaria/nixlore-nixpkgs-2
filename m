From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxwidgets-kicad-macos init at 3.0.4
Date: Wed, 06 Jan 2021 23:39:53 +0000
Message-ID: <98538.c755780768@nixpkgs.nixlore.dev>
In-Reply-To: <98538@nixpkgs.nixlore.dev>
References: <98538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98538#issuecomment-755780768
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we need to reformat this as this is largely a copy-pasta of default.nix. I suppose, it would be better to define this via `wxGTK30-gtk3.overrideAttrs`.
