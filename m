From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblc3: 1.0.2 -> 1.0.3
Date: Sat, 20 May 2023 22:51:48 +0000
Message-ID: <233012.r1435453369@nixpkgs.nixlore.dev>
In-Reply-To: <233012@nixpkgs.nixlore.dev>
References: <233012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233012#pullrequestreview-1435453369
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, the rebuilds are transitive dependencies on pipewire, which in turn relies on this for its bluez plugin.

Reviewed-by: jansol <jansol@users.noreply.github.com>
