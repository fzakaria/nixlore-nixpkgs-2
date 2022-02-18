From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/os-specific/linux/virtio_vmmci: init at 0.4.0
Date: Fri, 18 Feb 2022 21:35:37 +0000
Message-ID: <154536.r887777432@nixpkgs.nixlore.dev>
In-Reply-To: <154536@nixpkgs.nixlore.dev>
References: <154536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154536#pullrequestreview-887777432
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks pretty much perfect and 100% compliant with the Nixpkgs contributing guidelines.

Let me quickly test all of this by spinning a NixOS VM with this kernel module inside a vmm(4) host, and I'll merge this PR.

Reviewed-by: lukateras <lukateras@users.noreply.github.com>
