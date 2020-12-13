From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Faulty hashes in openjdk8 prevent build of bazel
Date: Sun, 13 Dec 2020 12:12:10 +0000
Message-ID: <106381.c743998560@nixpkgs.nixlore.dev>
In-Reply-To: <106381@nixpkgs.nixlore.dev>
References: <106381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106381#issuecomment-743998560
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should use https://openjdk-sources.osci.io/openjdk8/ instead of mercurial/vcs https://hg.openjdk.java.net/jdk8u/jdk8u/archive
Those go into mailing lists with signatures and hopefully are stable
https://mail.openjdk.java.net/pipermail/jdk8u-dev/2020-July/012284.html
