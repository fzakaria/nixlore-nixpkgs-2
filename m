From: "MikiVanousek" <MikiVanousek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audacity fails: cannot write to `/run/user/1000`
Date: Sun, 30 Apr 2023 08:38:04 +0000
Message-ID: <221992.c1528971061@nixpkgs.nixlore.dev>
In-Reply-To: <221992@nixpkgs.nixlore.dev>
References: <221992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221992#issuecomment-1528971061
X-GitHub-Login: MikiVanousek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Filesystem      Size  Used Avail Use% Mounted on
tmpfs           1.6G  180K  1.6G   1% /run/user/1000
```
I see it is only 1.6G, 10% of the available ram.
