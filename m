From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinycc: 0.9.27 -> unstable-2021-10-09
Date: Sun, 10 Oct 2021 18:18:10 +0000
Message-ID: <141201.c939528720@nixpkgs.nixlore.dev>
In-Reply-To: <141201@nixpkgs.nixlore.dev>
References: <141201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141201#issuecomment-939528720
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

while you're at it, the homepage seems to have moved:
```
* Connected to tinycc.org (213.186.33.5) port 80 (#0)
> GET / HTTP/1.1
> Host: tinycc.org
> User-Agent: curl/7.76.1
> Accept: */*
> 
* Mark bundle as not supporting multiuse
< HTTP/1.1 302 Moved Temporarily
< server: nginx
< date: Sun, 10 Oct 2021 18:17:21 GMT
< content-type: text/html
< content-length: 138
< location: http://bellard.org/tcc
```
