From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] process-cpp: init at unstable-2021-05-11
Date: Thu, 29 Dec 2022 00:18:27 +0000
Message-ID: <207839.r1232091296@nixpkgs.nixlore.dev>
In-Reply-To: <207839@nixpkgs.nixlore.dev>
References: <207839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207839#pullrequestreview-1232091296
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 207839` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- process-cpp

---

Result of `nixpkgs-review pr 207839` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- process-cpp

---

No downstream consumer of this in Nixpkgs yet to verify its functionality but everything builds fine. There are some Doxygen docs that *could* be built & subsequently moved to a `doc` output, but as-is this LGTM.

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
