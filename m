From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron_bin: rename from electron
Date: Sun, 26 Feb 2023 15:09:47 +0000
Message-ID: <218406.c1445385157@nixpkgs.nixlore.dev>
In-Reply-To: <218406@nixpkgs.nixlore.dev>
References: <218406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218406#issuecomment-1445385157
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it makes more sense to name the packages `electron_23-bin` instead of `electron_bin_23`.
It looks nicer, makes review easier and seems consistent with what other packages are doing (e.g. `julia_16-bin` and `julia_18-bin`)

I have the change ready, let me know if you want me to force-push to your branch.
