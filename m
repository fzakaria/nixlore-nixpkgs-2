From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: fix sharedLibrary value usage
Date: Sat, 18 Dec 2021 14:27:44 +0000
Message-ID: <151185.c997210114@nixpkgs.nixlore.dev>
In-Reply-To: <151185@nixpkgs.nixlore.dev>
References: <151185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151185#issuecomment-997210114
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah if it works on all platforms then nice.


I tend to avoid `-delete` since its not in all versions of find. I guess its fine in nix since we use gnu find everywhere
