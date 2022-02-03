From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] go, buildGoModule, buildGoPackage: default to 1.17
Date: Thu, 03 Feb 2022 05:07:10 +0000
Message-ID: <154059.c1028607441@nixpkgs.nixlore.dev>
In-Reply-To: <154059@nixpkgs.nixlore.dev>
References: <154059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154059#issuecomment-1028607441
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> once it gets moved to staging

It isn't going to staging, going to master. That's why I've been waiting for the regression fixes from staging-next to clear.

The vendor hashes are too much of a hassle to have this sit in staging for a couple of weeks, it's going to be a hassle just fixing them on master for the next couple of ~~weeks~~ months.
