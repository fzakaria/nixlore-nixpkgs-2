From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: fix srcStatic hash
Date: Mon, 28 Aug 2023 22:31:48 +0000
Message-ID: <251479.c1696515770@nixpkgs.nixlore.dev>
In-Reply-To: <251479@nixpkgs.nixlore.dev>
References: <251479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251479#issuecomment-1696515770
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does someone (@Ma27 maybe?) happen to have the original `grafana-10.1.0.linux-amd64.tar.gz` in one of their Nix stores? Unfortunately it never made it to Hydra. I'd like to diff and figure out what happened there.

I think it should be `/nix/store/mysg53a5zfbh4wg4s025f7klw65q7va7-grafana-10.1.0.linux-amd64.tar.gz`.
