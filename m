From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isync: 1.4.3 -> 1.4.4
Date: Fri, 03 Dec 2021 22:04:36 +0000
Message-ID: <148432.c985873790@nixpkgs.nixlore.dev>
In-Reply-To: <148432@nixpkgs.nixlore.dev>
References: <148432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148432#issuecomment-985873790
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks everyone, much appreciated :heart: :)
I'm glad that they made a timely new release (when I first got the CVE notification I couldn't find anything yet).

BTW: Does https://github.com/advisories/GHSA-2h85-c54w-28vc work for anyone? I still get an HTTP 404 error:
```console
$ curl -sI https://github.com/advisories/GHSA-2h85-c54w-28vc | head -n1
HTTP/2 404
```
