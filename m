From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openzwave: use official version
Date: Sat, 03 Apr 2021 16:13:39 +0000
Message-ID: <118391.c812886959@nixpkgs.nixlore.dev>
In-Reply-To: <118391@nixpkgs.nixlore.dev>
References: <118391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118391#issuecomment-812886959
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also can we put the doc into a separate output? It is quite massive.

```
openzwave: Ask if output path share/doc (117.2M) could be split with outputs = [ ... "doc" ];
```
