From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.cwlformat: fix build after ruamel-yaml update
Date: Sat, 12 Aug 2023 07:30:47 +0000
Message-ID: <248630.c1675764052@nixpkgs.nixlore.dev>
In-Reply-To: <248630@nixpkgs.nixlore.dev>
References: <248630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248630#issuecomment-1675764052
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 248630` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- cwltool
- cwltool.dist
- python310Packages.cwl-utils
- python310Packages.cwl-utils.dist
- python311Packages.cwl-utils
- python311Packages.cwl-utils.dist

  4 packages built:

- python310Packages.cwlformat
- python310Packages.cwlformat.dist
- python311Packages.cwlformat
- python311Packages.cwlformat.dist
