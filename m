From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inputplug: init at 0.4.0
Date: Fri, 20 Aug 2021 16:19:18 +0000
Message-ID: <134949.r735182645@nixpkgs.nixlore.dev>
In-Reply-To: <134949@nixpkgs.nixlore.dev>
References: <134949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134949#pullrequestreview-735182645
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

upstream includes a man page, use `installManPage` from `installShellFiles`

you can use `fetchCrate` to fetch from crates.io and remove the patch
