From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tartube-yt-dlp: 2.3.367 -> 2.4.093
Date: Mon, 29 Aug 2022 18:56:32 +0000
Message-ID: <187488.c1230725539@nixpkgs.nixlore.dev>
In-Reply-To: <187488@nixpkgs.nixlore.dev>
References: <187488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187488#issuecomment-1230725539
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mkg20001 @luc65r This line could need a comment explaining what it does
```
sed -i "/^\s*'pgi',$/d" setup.py
```
Looks a bit complicated
