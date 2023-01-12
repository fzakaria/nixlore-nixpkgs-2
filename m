From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hred: init at 1.5.0
Date: Thu, 12 Jan 2023 12:44:59 +0000
Message-ID: <210332.c1380285273@nixpkgs.nixlore.dev>
In-Reply-To: <210332@nixpkgs.nixlore.dev>
References: <210332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210332#issuecomment-1380285273
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you package this with `buildNpmPackage` instead? See [here](https://nixos.org/manual/nixpkgs/unstable/#javascript-buildNpmPackage) for docs.
