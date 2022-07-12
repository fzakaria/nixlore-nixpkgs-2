From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libressl fails to build on aarch64-darwin
Date: Tue, 12 Jul 2022 13:04:32 +0000
Message-ID: <181187.c1181735798@nixpkgs.nixlore.dev>
In-Reply-To: <181187@nixpkgs.nixlore.dev>
References: <181187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181187#issuecomment-1181735798
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems aarch64-darwin specific, yes. `aarch64-linux` and `x86_64-darwin` seem to work just fine.
