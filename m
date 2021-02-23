From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: Enable smbd support by default.
Date: Tue, 23 Feb 2021 17:19:39 +0000
Message-ID: <114064.c784364517@nixpkgs.nixlore.dev>
In-Reply-To: <114064@nixpkgs.nixlore.dev>
References: <114064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114064#issuecomment-784364517
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bb2020 Ah OK, that's good. What if I use the `kvm` package (e.g. `nix-shell -p kvm`), doesn't that pull in the non-samba version?

Thanks!
