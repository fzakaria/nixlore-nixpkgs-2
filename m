From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Electron 19
Date: Tue, 05 Jul 2022 18:02:39 +0000
Message-ID: <180260.c1175343973@nixpkgs.nixlore.dev>
In-Reply-To: <180260@nixpkgs.nixlore.dev>
References: <180260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180260#issuecomment-1175343973
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I run `pkgs/development/tools/electron/print-hashes.sh 19.0.7` the script tries to download https://atom.io/download/electron/v19.0.7/node-v19.0.7-headers.tar.gz which does not exist.

Do you know where to get the electron headers?
