From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] raspberry pi 4 updates - eeprom, fw, armstubs, linux-rpi
Date: Thu, 13 Jan 2022 23:08:24 +0000
Message-ID: <154389.c1012600711@nixpkgs.nixlore.dev>
In-Reply-To: <154389@nixpkgs.nixlore.dev>
References: <154389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154389#issuecomment-1012600711
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I think the kernel is fine:

```
Linux rpifour1 5.10.89 #1-NixOS SMP Tue Jan 1 00:00:00 UTC 1980 aarch64 GNU/Linux                                                                             
```

When I boot via tow-boot -> extlinux, it's fine.
