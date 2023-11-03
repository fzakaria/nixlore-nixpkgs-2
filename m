From: "JS-Dub" <JS-Dub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker image scanning issue
Date: Fri, 03 Nov 2023 00:04:21 +0000
Message-ID: <240509.c1791722919@nixpkgs.nixlore.dev>
In-Reply-To: <240509@nixpkgs.nixlore.dev>
References: <240509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240509#issuecomment-1791722919
X-GitHub-Login: JS-Dub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GlaciusTW @hanicab @micnem Try with `docker run --privileged` - this worked for me after getting the blank error.
