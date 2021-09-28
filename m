From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-kernel: Enable BTF
Date: Tue, 28 Sep 2021 10:17:04 +0000
Message-ID: <127922.c929053601@nixpkgs.nixlore.dev>
In-Reply-To: <127922@nixpkgs.nixlore.dev>
References: <127922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127922#issuecomment-929053601
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked this variant yesterday - error build.

There is enough free space on `/tmp`.
```
df -h /tmp
Filesystem      Size  Used Avail Use% Mounted on
tmpfs            16G  4.0K   16G   1% /tmp
```
