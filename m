From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vk-messenger:_5.0.1_=E2=86=92_5.2.3,_enable_on_?= =?utf-8?q?darwin?=
Date: Thu, 05 Nov 2020 19:21:50 +0000
Message-ID: <102927.r524593992@nixpkgs.nixlore.dev>
In-Reply-To: <102927@nixpkgs.nixlore.dev>
References: <102927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102927#pullrequestreview-524593992
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Its uses fixed-version url now, though takes some time to download
```fish
$ date; nix-prefetch-url https://web.archive.org/web/20201105174155/https://desktop.userapi.com/mac/master/vk.dmg; date
Чт 05 ноя 2020 22:06:17 MSK
[86.6 MiB DL]
path is '/nix/store/v2a5zxrhmmxg8jsyljgvhlirzwayhkhl-vk.dmg'
08walaii4293qd3hqm2bva7p415bmmqpjfi3svavfx4336wyj2ha
Чт 05 ноя 2020 22:18:22 MSK
```

Reviewed-by: ghost <ghost@users.noreply.github.com>
