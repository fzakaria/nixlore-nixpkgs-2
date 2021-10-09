From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: minor improvements to implement worker-support
Date: Sat, 09 Oct 2021 12:58:12 +0000
Message-ID: <140979.r775576729@nixpkgs.nixlore.dev>
In-Reply-To: <140979@nixpkgs.nixlore.dev>
References: <140979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140979#pullrequestreview-775576729
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Actually, we should also set `enableRedis` to `true` by default in the package.
