From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fakeroute`: upstream is 404 and even removed from The Wayback Machine
Date: Tue, 07 Dec 2021 23:37:42 +0000
Message-ID: <149201.c988343191@nixpkgs.nixlore.dev>
In-Reply-To: <149201@nixpkgs.nixlore.dev>
References: <149201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149201#issuecomment-988343191
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, he's excluded his entire site. Most likely he's reorganised everything and broken the URL.
```
$ curl https://moxie.org/robots.txt
User-agent: ia_archiver
Disallow: /
```
