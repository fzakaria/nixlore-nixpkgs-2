From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cargo test` and `buildRustCrate` disagree on test module names
Date: Mon, 05 Dec 2022 06:16:24 +0000
Message-ID: <204051.c1336802393@nixpkgs.nixlore.dev>
In-Reply-To: <204051@nixpkgs.nixlore.dev>
References: <204051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204051#issuecomment-1336802393
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a reason you're using `buildRustCrate` over `buildRustPackage`?
