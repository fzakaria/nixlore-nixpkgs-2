From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cargo-watch` build failure on aarch64-darwin
Date: Wed, 17 Nov 2021 07:06:05 +0000
Message-ID: <146349.c971277176@nixpkgs.nixlore.dev>
In-Reply-To: <146349@nixpkgs.nixlore.dev>
References: <146349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146349#issuecomment-971277176
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CoreFoundation and Foundation need to be added to the buildInputs
