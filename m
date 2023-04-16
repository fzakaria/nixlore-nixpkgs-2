From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] staging-next-22.11 - iteration 7 - 2023-04-13
Date: Sun, 16 Apr 2023 15:12:55 +0000
Message-ID: <226003.c1510409972@nixpkgs.nixlore.dev>
In-Reply-To: <226003@nixpkgs.nixlore.dev>
References: <226003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226003#issuecomment-1510409972
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c: any suggestion on what approach to take about the [libreoffice tests](https://hydra.nixos.org/build/215973648/nixlog/6/tail) that regressed due to [libxml2 security update](https://gitlab.gnome.org/GNOME/libxml2/-/compare/v2.10.3...v2.10.4)?  (I verified that just reverting the single commit makes the errors go away.)
