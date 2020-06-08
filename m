From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua.pkgs.pulseaudio: Move from generated to lua-packages.nix
Date: Mon, 08 Jun 2020 05:32:04 +0000
Message-ID: <89767.c640378659@nixpkgs.nixlore.dev>
In-Reply-To: <89767@nixpkgs.nixlore.dev>
References: <89767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89767#issuecomment-640378659
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems to have been added in doronbehar@922de4f. Not sure if the file only contains packages to be generated or it does something different.

These are files to be generated. If I hadn't done so at https://github.com/doronbehar/nixpkgs/commit/922de4f4b54858a4938a5593d50b5a5eecd47712, https://github.com/NixOS/nixpkgs/pull/89632 wouldn't have added it to the generated set.
