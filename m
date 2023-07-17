From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pytorch on darwin with GPU (MPS) support
Date: Mon, 17 Jul 2023 01:44:05 +0000
Message-ID: <243868.c1637273494@nixpkgs.nixlore.dev>
In-Reply-To: <243868@nixpkgs.nixlore.dev>
References: <243868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243868#issuecomment-1637273494
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yup, that makes for two TODOs
- [ ] Add MPS support to the source build `python3Packages.torch`
- [ ] Add python 3.11, 3.12 support to torch-bin
