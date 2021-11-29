From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betaflight-configurator: 10.7.0 -> 10.7.1
Date: Mon, 29 Nov 2021 23:56:34 +0000
Message-ID: <143545.c982140291@nixpkgs.nixlore.dev>
In-Reply-To: <143545@nixpkgs.nixlore.dev>
References: <143545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143545#issuecomment-982140291
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~@SuperSandro2000 Is there a way to tell @r-ryantm to rebase this on current master? My [other variant of the betaflight-configurator package](https://github.com/aeronautical-informatics/drone-tools) works with the current master, so I would believe this one does too. However, when I call `nix-review` on this one I still get the broken build (with the old `nwjs`). So I can not easily test.~~

Works, LGTM!
