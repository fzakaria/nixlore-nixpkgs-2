From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firewalld
Date: Mon, 28 Nov 2022 03:31:17 +0000
Message-ID: <165882.c1328489456@nixpkgs.nixlore.dev>
In-Reply-To: <165882@nixpkgs.nixlore.dev>
References: <165882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165882#issuecomment-1328489456
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just having it packaged isn't enough. We need it integrated into the NixOS module system. I haven't had a strong motivation to actually work on that since nftables works well enough for my use cases. But yes, we absolutely should have proper support for firewalld.
