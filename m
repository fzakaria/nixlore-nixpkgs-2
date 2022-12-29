From: "johnalotoski" <johnalotoski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Packaging request] Bluemail
Date: Thu, 29 Dec 2022 05:12:37 +0000
Message-ID: <154270.c1367077301@nixpkgs.nixlore.dev>
In-Reply-To: <154270@nixpkgs.nixlore.dev>
References: <154270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154270#issuecomment-1367077301
X-GitHub-Login: johnalotoski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pmarreck, try:
```
bluemail --disable-gpu-sandbox
```

See ref [link](https://aur.archlinux.org/packages/bluemail#:~:text=after%20I%20added-,%2D%2Ddisable%2Dgpu%2Dsandbox,-to%20bluemail%2Dflags) and others like it for discussion.
