From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clamav: 0.103.3 -> 0.103.5
Date: Fri, 14 Jan 2022 17:03:02 +0000
Message-ID: <155019.c1013299114@nixpkgs.nixlore.dev>
In-Reply-To: <155019@nixpkgs.nixlore.dev>
References: <155019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155019#issuecomment-1013299114
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a WIP update to version 0.104.2 but it fails to pass tests, in case someone is interested to continue the work :)
https://github.com/rapenne-s/nixpkgs/commit/c5f2ed77a517f8d5686c407615abb2d13881537b

The build system changed to cmake which makes the update non trivial.
