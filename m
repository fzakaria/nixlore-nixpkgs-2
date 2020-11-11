From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpdf: 10.0.1 -> 10.0.3
Date: Wed, 11 Nov 2020 22:37:52 +0000
Message-ID: <103257.r528586251@nixpkgs.nixlore.dev>
In-Reply-To: <103257@nixpkgs.nixlore.dev>
References: <103257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103257#pullrequestreview-528586251
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

failures are broken on master:
```
https://github.com/NixOS/nixpkgs/pull/103257
1 package failed to build:
ocrmypdf

9 packages built:
cups-filters img2pdf pdfarranger python37Packages.img2pdf python37Packages.pikepdf python38Packages.pikepdf qpdf splix system-config-printer
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
