From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Upstream basic worker support from `dali99/nixos-matrix-modules`
Date: Fri, 07 Jul 2023 08:53:21 +0000
Message-ID: <242026.c1625081359@nixpkgs.nixlore.dev>
In-Reply-To: <242026@nixpkgs.nixlore.dev>
References: <242026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242026#issuecomment-1625081359
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I picked workers.instances so that it's open for `workers.federationSenders = 2;` in the future
