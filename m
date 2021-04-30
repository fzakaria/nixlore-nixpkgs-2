From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchCargoTarball: Normalize the fetched files to make hashes more stable?
Date: Fri, 30 Apr 2021 16:29:11 +0000
Message-ID: <121259.c830212429@nixpkgs.nixlore.dev>
In-Reply-To: <121259@nixpkgs.nixlore.dev>
References: <121259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121259#issuecomment-830212429
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is already some kind of normalisation https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/rust/cargo-vendor-normalise.py
