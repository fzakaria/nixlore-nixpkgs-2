From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod: 6.1.30 -> 6.1.31, 6.3.3 -> 6.3.5
Date: Wed, 31 May 2023 20:48:04 +0000
Message-ID: <235215.c1570930919@nixpkgs.nixlore.dev>
In-Reply-To: <235215@nixpkgs.nixlore.dev>
References: <235215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235215#issuecomment-1570930919
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do you mean shuttering on output or input? i possibly got a similar thing on lts (the last PR), after some cpu intense task noisetorch (mic filtering) gone into a crazy shuttering.
After switching the input source (non filtered) it was fine again. 
Asking to be sure, as i got rare things like that on my zfs setup sometimes. (other issues)
