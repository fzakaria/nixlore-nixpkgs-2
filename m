From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: enable PERSISTENT_KEYRINGS and KEYS_REQUEST_CACHE
Date: Tue, 02 Aug 2022 10:46:54 +0000
Message-ID: <184770.c1202321962@nixpkgs.nixlore.dev>
In-Reply-To: <184770@nixpkgs.nixlore.dev>
References: <184770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184770#issuecomment-1202321962
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 184770` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- linux_testing_bcachefs

  3 packages failed to build:

- linux_5_4_hardened
- linux_latest-libre
- linux_mptcp

  9 packages built:

- linux_4_14_hardened
- linux_4_19_hardened
- linux_5_10_hardened
- linux_hardened (linux_5_15_hardened)
- linux_5_18_hardened
- linux_latest (linux_testing)
- linux_xanmod
- linux_xanmod_latest
- linux_xanmod_tt

Failures seem unrelated.
