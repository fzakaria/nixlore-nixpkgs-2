From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.schema-salad: add missing dependency
Date: Sat, 12 Aug 2023 07:28:27 +0000
Message-ID: <248664.c1675762866@nixpkgs.nixlore.dev>
In-Reply-To: <248664@nixpkgs.nixlore.dev>
References: <248664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248664#issuecomment-1675762866
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 248664` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- cwltool
- cwltool.dist
- python310Packages.cwl-utils
- python310Packages.cwl-utils.dist
- python311Packages.cwl-utils
- python311Packages.cwl-utils.dist

  8 packages built:

- python310Packages.cwl-upgrader
- python310Packages.cwl-upgrader.dist
- python310Packages.schema-salad
- python310Packages.schema-salad.dist
- python311Packages.cwl-upgrader
- python311Packages.cwl-upgrader.dist
- python311Packages.schema-salad
- python311Packages.schema-salad.dist
