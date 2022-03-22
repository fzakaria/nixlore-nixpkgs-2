From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-cpp: fix use with CMake and clean up
Date: Tue, 22 Mar 2022 20:41:53 +0000
Message-ID: <165263.r917860184@nixpkgs.nixlore.dev>
In-Reply-To: <165263@nixpkgs.nixlore.dev>
References: <165263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165263#pullrequestreview-917860184
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with my Hydra PR that uses `prometheus-cpp`, and everything still appeared to work, so... Nice.

---

Result of `nixpkgs-review pr 165263` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- minetestserver (minetestserver_5)
- prometheus-cpp

Reviewed-by: cole-h <cole-h@users.noreply.github.com>
