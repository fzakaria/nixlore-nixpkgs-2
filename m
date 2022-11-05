From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apple-sdk-13
Date: Sat, 05 Nov 2022 17:59:40 +0000
Message-ID: <199730.c1304601415@nixpkgs.nixlore.dev>
In-Reply-To: <199730@nixpkgs.nixlore.dev>
References: <199730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199730#issuecomment-1304601415
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicate of https://github.com/NixOS/nixpkgs/issues/101229
being worked on, see progress reports in https://discourse.nixos.org/t/nix-macos-monthly/12330/18
Often one can patch-out use of non-essential features of the newer SDKs. There is also an impure 11.0 SDK using #176661.
