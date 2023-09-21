From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: 1.20.4-0 -> 1.20.4-1
Date: Thu, 21 Sep 2023 20:36:31 +0000
Message-ID: <256522.r1638663151@nixpkgs.nixlore.dev>
In-Reply-To: <256522@nixpkgs.nixlore.dev>
References: <256522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256522#pullrequestreview-1638663151
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-build -A forgejo -A forgejo.tests` passed. (And vendorHash doesn't need changing.)

Reviewed-by: bjornfor <bjornfor@users.noreply.github.com>
