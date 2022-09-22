From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "rustc: build with jemalloc"
Date: Thu, 22 Sep 2022 04:17:30 +0000
Message-ID: <192328.c1254505021@nixpkgs.nixlore.dev>
In-Reply-To: <192328@nixpkgs.nixlore.dev>
References: <192328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192328#issuecomment-1254505021
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/NixOS/nixpkgs/pull/180931 is also working on moving rust to 11.0.

Yup, I know -- this was just a stopgap (if it actually fixed the issue at hand), and might've caused some issues for a few packages.

(Though Go hasn't had any issues with this, AFAIK?)
