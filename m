From: "jozefcifre" <jozefcifre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pencil: crash startup sway/wayland
Date: Sun, 10 Sep 2023 21:31:38 +0000
Message-ID: <187298.c1712944654@nixpkgs.nixlore.dev>
In-Reply-To: <187298@nixpkgs.nixlore.dev>
References: <187298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187298#issuecomment-1712944654
X-GitHub-Login: jozefcifre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream bug: [evolus/pencil#724](https://github.com/evolus/pencil/issues/724)
> 
> Workaround: `nix-shell -p pencil --run 'pencil --disable-seccomp-filter-sandbox'`

https://github.com/evolus/pencil/issues/781#issue-1889321828
