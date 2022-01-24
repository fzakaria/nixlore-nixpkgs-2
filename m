From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mkdocs: move to python3Packages.mkdocs and 1.2.1 -> 1.2.3
Date: Mon, 24 Jan 2022 14:53:00 +0000
Message-ID: <156347.c1020182706@nixpkgs.nixlore.dev>
In-Reply-To: <156347@nixpkgs.nixlore.dev>
References: <156347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156347#issuecomment-1020182706
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just in case anyone is wondering, my plan is to follow this up with `mkdocs-material` and `mkdocs-material-extensions`, and then once `pdm` lands in `master` I'm going to add `mkdocstrings` which is a Python package that allows rolling docstrings directly into a mkdocs page.
