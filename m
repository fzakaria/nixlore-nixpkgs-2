From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meteor: Missing shared libraries: libcurl.so.4 & liblzma.so.5
Date: Sat, 22 Apr 2023 09:02:45 +0000
Message-ID: <216969.c1518569755@nixpkgs.nixlore.dev>
In-Reply-To: <216969@nixpkgs.nixlore.dev>
References: <216969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216969#issuecomment-1518569755
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding curl and lzma to https://github.com/NixOS/nixpkgs/blob/d2c3bf424abb78f3879f5a9f9983e85f1bbaa4aa/pkgs/servers/meteor/default.nix#L82 may fix it
