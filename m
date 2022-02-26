From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unpack-bootstrap-tools.sh: use patchelf to undo nuke-refs and nothing else
Date: Sat, 26 Feb 2022 06:53:14 +0000
Message-ID: <161925.c1051709623@nixpkgs.nixlore.dev>
In-Reply-To: <161925@nixpkgs.nixlore.dev>
References: <161925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161925#issuecomment-1051709623
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently this broke ~~arm64~~ libc<2.33.  I will investigate.  Converting to draft in the meantime.
