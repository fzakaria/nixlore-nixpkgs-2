From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] Support more FUSE packages on Darwin
Date: Mon, 12 Apr 2021 15:19:16 +0000
Message-ID: <118269.c817899514@nixpkgs.nixlore.dev>
In-Reply-To: <118269@nixpkgs.nixlore.dev>
References: <118269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118269#issuecomment-817899514
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 118269` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- libsForQt512.plasma-vault

  1 package failed to build and already failed to build on hydra master:

- libsForQt514.plasma-vault: log was empty

  1 package failed to build and are new build failure:

- securefs: log was empty

21 packages built:

- _9pfs
- acd-cli
- aefs
- afuse
- android-file-transfer
- boxfs
- cryfs
- curlftpfs
- dislocker
- fuse-emulator
- gitfs
- hubicfuse
- jmtpfs
- libsForQt5.plasma-vault (libsForQt515.plasma-vault ,plasma5Packages.plasma-vault)
- libspectrum
- moosefs
- s3backer
- spaceFM
- svnfs
- tmsu
- wdfs
