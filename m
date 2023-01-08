From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.wasm4: init at 2.5.3
Date: Sun, 08 Jan 2023 23:23:00 +0000
Message-ID: <196215.c1374957736@nixpkgs.nixlore.dev>
In-Reply-To: <196215@nixpkgs.nixlore.dev>
References: <196215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196215#issuecomment-1374957736
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you package this with `buildNpmPackage` instead? See [here](https://nixos.org/manual/nixpkgs/unstable/#javascript-buildNpmPackage) for docs.
