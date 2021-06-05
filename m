From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.lttng-modules: 2.10.5 -> 2.12.6
Date: Sat, 05 Jun 2021 14:34:47 +0000
Message-ID: <125797.c855248899@nixpkgs.nixlore.dev>
In-Reply-To: <125797@nixpkgs.nixlore.dev>
References: <125797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125797#issuecomment-855248899
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 125797` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

4 packages marked as broken and skipped:

- linuxPackages-libre.lttng-modules
- linuxPackages_hardkernel_4_14.lttng-modules
- linuxPackages_hardkernel_latest.lttng-modules
- linuxPackages_latest-libre.lttng-modules

  12 packages failed to build and are new build failures:

- linuxPackages.lttng-modules: plain log <https://termbin.com/rgik7>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/e7612636f5f1df5e2c49dca03283f5e6/raw/index.html>
- (linuxPackages_5_10.lttng-modules): log was empty
- linuxPackages_5_11.lttng-modules: log was empty
- linuxPackages_5_12.lttng-modules: log was empty
- (linuxPackages_latest.lttng-modules): log was empty
- linuxPackages_5_4.lttng-modules: log was empty
- linuxPackages_hardened.lttng-modules: log was empty
- linuxPackages_latest_hardened.lttng-modules: log was empty
- linuxPackages_lqx.lttng-modules: log was empty
- linuxPackages_testing_bcachefs.lttng-modules: log was empty
- linuxPackages_xanmod.lttng-modules: log was empty
- linuxPackages_zen.lttng-modules: log was empty

4 packages built:

- linuxPackages_4_14.lttng-modules
- linuxPackages_4_19.lttng-modules
- linuxPackages_4_4.lttng-modules
- linuxPackages_4_9.lttng-modules
