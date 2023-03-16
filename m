From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: build dri for arm
Date: Thu, 16 Mar 2023 09:02:58 +0000
Message-ID: <221290.c1471557904@nixpkgs.nixlore.dev>
In-Reply-To: <221290@nixpkgs.nixlore.dev>
References: <221290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221290#issuecomment-1471557904
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we have `stdenv.isArm`? Also, looks like Panfrost/armv7 designs do exist, e.g. https://semiconductor.samsung.com/processor/mobile-processor/exynos-5-octa-5420/
