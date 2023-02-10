From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quictls: 3.0.7 -> 3.0.8
Date: Fri, 10 Feb 2023 01:29:02 +0000
Message-ID: <215507.c1425053434@nixpkgs.nixlore.dev>
In-Reply-To: <215507@nixpkgs.nixlore.dev>
References: <215507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215507#issuecomment-1425053434
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested with curl
```
./results/curlHTTP3/bin/curl --http3 -I https://nichi.co
HTTP/3 200
```
