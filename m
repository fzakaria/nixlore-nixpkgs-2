From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustPlatform.buildRustPackage-based packages: cargoBuildFlags is not overridable
Date: Sat, 05 Jun 2021 20:15:16 +0000
Message-ID: <103130.c855290205@nixpkgs.nixlore.dev>
In-Reply-To: <103130@nixpkgs.nixlore.dev>
References: <103130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103130#issuecomment-855290205
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just checked and it seems as I can use custom `cargoBuildFlags` on `master` (cf97b2aeec8d838b49c9ef64224ab47b4c09f1b6). @kisik21 can you check if that's still a problem for you? :)
