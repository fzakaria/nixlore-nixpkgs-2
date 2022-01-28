From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.types-futures: 3.3.7 -> 3.3.8
Date: Fri, 28 Jan 2022 12:05:48 +0000
Message-ID: <157115.c1024152180@nixpkgs.nixlore.dev>
In-Reply-To: <157115@nixpkgs.nixlore.dev>
References: <157115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157115#issuecomment-1024152180
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 157115` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build and already failed to build on hydra master:

- python310Packages.apache-beam: log was empty
- python39Packages.apache-beam: log was empty

9 packages built:

- or-tools
- python310Packages.mypy-protobuf
- python310Packages.ortools
- python310Packages.types-futures
- python310Packages.types-protobuf
- python39Packages.mypy-protobuf
- python39Packages.ortools
- python39Packages.types-futures
- python39Packages.types-protobuf
