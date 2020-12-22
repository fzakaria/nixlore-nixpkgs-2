From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: 4.15.1 -> 4.16.1.2
Date: Tue, 22 Dec 2020 17:06:00 +0000
Message-ID: <107126.c749662242@nixpkgs.nixlore.dev>
In-Reply-To: <107126@nixpkgs.nixlore.dev>
References: <107126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107126#issuecomment-749662242
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107126` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- dtrx

  4 packages failed to build:

- diffoscope
- python37Packages.osc
- python38Packages.osc
- python39Packages.osc

  11 packages built:

- clair
- epm
- libmodulemd
- libsolv
- python37Packages.libmodulemd
- python37Packages.rpm
- python38Packages.libmodulemd
- rpm (python38Packages.rpm)
- python39Packages.libmodulemd
- python39Packages.rpm
- rpmextract
