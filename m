From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.doctoc: init at 2.2.1
Date: Thu, 12 Jan 2023 04:06:35 +0000
Message-ID: <210298.c1379784984@nixpkgs.nixlore.dev>
In-Reply-To: <210298@nixpkgs.nixlore.dev>
References: <210298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210298#issuecomment-1379784984
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you package this with `buildNpmPackage` instead? See [here](https://nixos.org/manual/nixpkgs/unstable/#javascript-buildNpmPackage) for docs.
