From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36: enable ctypes.util.find_library patch
Date: Wed, 13 Jan 2021 13:01:08 +0000
Message-ID: <109262.c759433685@nixpkgs.nixlore.dev>
In-Reply-To: <109262@nixpkgs.nixlore.dev>
References: <109262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109262#issuecomment-759433685
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109262` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- multibootusb

  2 packages failed to build and are new build failures:

- doh-proxy: log was empty
- plover.dev: log was empty

2 packages built:

- python36
- python36Full
