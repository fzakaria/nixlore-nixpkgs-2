From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calico-various,calicoctl,confd-calico: init at 3.24.5
Date: Mon, 12 Dec 2022 13:22:16 +0000
Message-ID: <203932.c1346490601@nixpkgs.nixlore.dev>
In-Reply-To: <203932@nixpkgs.nixlore.dev>
References: <203932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203932#issuecomment-1346490601
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The cgo build process also proved to be quite tricky, so for now calico-felix and calico-node, both of which depend on libbpf, have not been packaged.

Maybe add a comment for that
