From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: wait for network-online.target
Date: Sat, 23 Sep 2023 13:18:13 +0000
Message-ID: <256762.c1732316858@nixpkgs.nixlore.dev>
In-Reply-To: <256762@nixpkgs.nixlore.dev>
References: <256762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256762#issuecomment-1732316858
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wondering if we should do the same on 23.05.
IIRC `network.target` is not what you need in 99% of all cases anyways.
