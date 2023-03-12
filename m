From: "posch" <posch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipmitool: add enterprise-numbers file
Date: Sun, 12 Mar 2023 10:58:53 +0000
Message-ID: <220508.c1465160112@nixpkgs.nixlore.dev>
In-Reply-To: <220508@nixpkgs.nixlore.dev>
References: <220508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220508#issuecomment-1465160112
X-GitHub-Login: posch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or we can use the internet archive.

Indeed, I hadn't thought of this, and nixpkgs is already using archive.org quite a number of times.

There was only one version of enterprise-numbers.txt in the wayback machine. I used "Save Page Now" to create an up-to-date copy and modified default.nix to use it.
