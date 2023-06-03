From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/vault: init
Date: Sat, 03 Jun 2023 22:26:06 +0000
Message-ID: <129426.c1575231737@nixpkgs.nixlore.dev>
In-Reply-To: <129426@nixpkgs.nixlore.dev>
References: <129426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129426#issuecomment-1575231737
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing in favor of #216230 which got merged a few weeks ago and added `services.vault-agent` and `services.consul-template` and is now available in 23.05

See https://github.com/NixOS/nixpkgs/blob/f29031e265170c9d67511a7834658e646f98d499/nixos/doc/manual/release-notes/rl-2305.section.md#new-services-sec-release-2305-new-services
