From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: build dri for arm
Date: Thu, 16 Mar 2023 08:27:45 +0000
Message-ID: <221290.c1471513356@nixpkgs.nixlore.dev>
In-Reply-To: <221290@nixpkgs.nixlore.dev>
References: <221290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221290#issuecomment-1471513356
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tegra` only works with aarch64 SoCs I believe, not 100% sure about `panfrost` but I can't think of any armv7 SoCs with Bifrost or newer GPUs off the top of my head.
