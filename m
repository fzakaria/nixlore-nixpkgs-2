From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6: fix mkspecs files for qmake
Date: Tue, 07 Feb 2023 15:20:55 +0000
Message-ID: <214943.c1420952915@nixpkgs.nixlore.dev>
In-Reply-To: <214943@nixpkgs.nixlore.dev>
References: <214943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214943#issuecomment-1420952915
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested newly-added `bambootracker-qt6` by removing the workaround there, successfully builds now.

https://github.com/NixOS/nixpkgs/blob/20b56434fc12ab3e548c2eb8d9391a9ccf29a2c1/pkgs/applications/audio/bambootracker/default.nix#L28-L33
