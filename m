From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-ls: 0.22.0 -> 0.23.0
Date: Thu, 28 Oct 2021 09:25:09 +0000
Message-ID: <143335.c953670395@nixpkgs.nixlore.dev>
In-Reply-To: <143335@nixpkgs.nixlore.dev>
References: <143335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143335#issuecomment-953670395
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 yes

![image](https://user-images.githubusercontent.com/9866621/139227805-3e28717d-ae78-4bbe-90ad-53bb973ff150.png)


I tried `nixpkgs-review pr --no-shell --post-result 143335 --build-args "--option substituters https://cache.nixos.org/"` and it still failed. I might need to collect garbage first though because I ran it without the args once
