From: "ymrtech" <ymrtech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DaVinci Resolve Studio 18 Beta or atleast Studio 17
Date: Fri, 24 Mar 2023 18:53:31 +0000
Message-ID: <180656.c1483268600@nixpkgs.nixlore.dev>
In-Reply-To: <180656@nixpkgs.nixlore.dev>
References: <180656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180656#issuecomment-1483268600
X-GitHub-Login: ymrtech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jshcmpbll any chance you could update the davinci resolve package to 18 please? I'd try to do that myself but not at all familiar enough with nix packages to make that kind of upgrade myself :(

Edit: never mind. Davinci resolve segfaults and thumbnails are not loading. Tried on NixOS and Arch and oddly enough getting the same issue on two different computers. Guess I'll try some other video editor :(

Edit: through more searching turns out my problem is that the free version doesn't support importing .mp4 files, how lame!
