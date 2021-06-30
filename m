From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: virt-manager: enable aarch64-darwin
Date: Wed, 30 Jun 2021 23:55:43 +0000
Message-ID: <128767.r696703350@nixpkgs.nixlore.dev>
In-Reply-To: <128767@nixpkgs.nixlore.dev>
References: <128767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128767#pullrequestreview-696703350
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please convert all ``platforms.linux ++ platforms.darwin`` to ``platforms.unix``
