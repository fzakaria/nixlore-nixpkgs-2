From: "ecoughlan" <ecoughlan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plex-media-player is unable to initialize OpenGL
Date: Wed, 02 Jun 2021 21:20:35 +0000
Message-ID: <123173.c853390290@nixpkgs.nixlore.dev>
In-Reply-To: <123173@nixpkgs.nixlore.dev>
References: <123173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123173#issuecomment-853390290
X-GitHub-Login: ecoughlan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been fixed in upstream master (i believe in plexinc/plex-media-player@5430cd807250a8f7329baad76b15a363f35b53fa), but they haven't made a release in more than a year. With this upgrade it works again: ecoughlan/nixpkgs@f4e500137186f2ec707fe7f298b730b40de41dba
