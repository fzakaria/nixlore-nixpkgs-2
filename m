From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] evolution-data-server: 3.44.1 -> 3.44.2
Date: Fri, 03 Jun 2022 15:25:05 +0000
Message-ID: <175103.c1146074295@nixpkgs.nixlore.dev>
In-Reply-To: <175103@nixpkgs.nixlore.dev>
References: <175103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175103#issuecomment-1146074295
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Batched up #175101, #175103, #175461, #175462, #175721 as https://github.com/NixOS/nixpkgs/compare/08950a6e29cf7bddee466592eb790a417550f7f9...70b595b1ba1a9565658e73b98b9737f9cf52bac0 and built `nixosTests.gnome`, `nixosTests.gnome-xorg` and tested with a VM on 70b595b1ba1a9565658e73b98b9737f9cf52bac0, x86_64-linux.

| ![](https://user-images.githubusercontent.com/20080233/171882923-32c80987-6b54-4de2-bf4a-9e46571c8bb7.png) | ![](https://user-images.githubusercontent.com/20080233/171883593-a61271b5-79e9-4a8b-b787-40ac12abd3df.png) |
|---|---|

(Btw this PR is probably blocking r-ryantm from [creating PR for evolution update](https://r.ryantm.com/log/updatescript/evolution/2022-06-03.log))
