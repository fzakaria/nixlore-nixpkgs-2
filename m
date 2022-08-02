From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wizer: init at 1.4.0
Date: Tue, 02 Aug 2022 02:09:22 +0000
Message-ID: <184597.c1201933595@nixpkgs.nixlore.dev>
In-Reply-To: <184597@nixpkgs.nixlore.dev>
References: <184597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184597#issuecomment-1201933595
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `darwin.apple_sdk_11_0.callPackage` for `rust` or `buildRustPackage` doesn't work at the moment, it is being worked on as part of https://github.com/NixOS/nixpkgs/pull/180931.
