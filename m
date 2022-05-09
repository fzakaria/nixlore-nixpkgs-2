From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] Fix broken CMake-generated pkg-config files
Date: Mon, 09 May 2022 08:48:35 +0000
Message-ID: <172150.c1120822115@nixpkgs.nixlore.dev>
In-Reply-To: <172150@nixpkgs.nixlore.dev>
References: <172150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172150#issuecomment-1120822115
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `rg -g '*.pc' '}//nix' /nix/store` additionally outputs:

- openobex
- libeml
- libffmpegthumbnailer
- libmatroska
- libKActivities
- KF5CalendarCore
- libeml
