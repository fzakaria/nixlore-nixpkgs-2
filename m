From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deepdiff: fixup after incorrect update
Date: Thu, 19 May 2022 08:20:45 +0000
Message-ID: <173575.c1131389188@nixpkgs.nixlore.dev>
In-Reply-To: <173575@nixpkgs.nixlore.dev>
References: <173575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173575#issuecomment-1131389188
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`x86_64-linux`
2 packages marked as broken and skipped:
python310Packages.pytest-ansible python39Packages.pytest-ansible

10 packages failed to build:
ansible ansible-lint ansible_2_13 kargo python39Packages.ansible python39Packages.ansible-compat python39Packages.ansible-kernel python39Packages.ansible-runner ttp python39Packages.ttp-templates

17 packages built:
appdaemon deepdiff home-assistant-component-tests.apple_tv python310Packages.ansible python310Packages.ansible-compat python310Packages.ansible-core python310Packages.ansible-kernel python310Packages.ansible-lint python310Packages.ansible-runner python310Packages.deepdiff python310Packages.pyatv python310Packages.runway-python python310Packages.ttp python310Packages.ttp-templates python39Packages.pyatv python39Packages.runway-python sublime-music
