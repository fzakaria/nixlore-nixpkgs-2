From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/kubernetes: Don't re-import <nixpkgs>
Date: Thu, 16 Jul 2020 06:45:38 +0000
Message-ID: <93228.c659194422@nixpkgs.nixlore.dev>
In-Reply-To: <93228@nixpkgs.nixlore.dev>
References: <93228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93228#issuecomment-659194422
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg test kubernetes.rbac.singlenode kubernetec.rbac.multinode kubernetes.dns.singlenode kubernetes.dns.multinode
