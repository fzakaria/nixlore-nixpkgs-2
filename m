From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xorgserver: fixup build on *-darwin
Date: Mon, 06 Mar 2023 17:21:28 +0000
Message-ID: <219852.c1456571645@nixpkgs.nixlore.dev>
In-Reply-To: <219852@nixpkgs.nixlore.dev>
References: <219852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219852#issuecomment-1456571645
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also built `xorg.xorgserver` ~with/without sandbox~ (maybe I was wrong?) on aarch64-darwin, I don't know why ofborg fails.

EDIT: the failure is still not reproducible on my machine...
