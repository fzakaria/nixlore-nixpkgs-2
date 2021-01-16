From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.ipyvue: 1.4.1 -> 1.5.0
Date: Sat, 16 Jan 2021 10:41:19 +0000
Message-ID: <109485.c761542064@nixpkgs.nixlore.dev>
In-Reply-To: <109485@nixpkgs.nixlore.dev>
References: <109485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109485#issuecomment-761542064
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109485` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build and are new build failures:

- python37Packages.qiskit: log was empty
- python37Packages.qiskit-ibmq-provider: log https://termbin.com/2sl5 <https://termbin.com/2sl5>
- python38Packages.qiskit: log was empty
- python38Packages.qiskit-ibmq-provider: log https://termbin.com/6w6q <https://termbin.com/6w6q>

6 packages built:

- python37Packages.ipyvue
- python37Packages.ipyvuetify
- python38Packages.ipyvue
- python38Packages.ipyvuetify
- python39Packages.ipyvue
- python39Packages.ipyvuetify
