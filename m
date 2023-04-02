From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adoptopenjdk-bin, zulu8, zulu, graalvm8-ce, graalvm11-ce: remove demo, sample, and broken man pages
Date: Sun, 02 Apr 2023 02:48:46 +0000
Message-ID: <121657.c1493206447@nixpkgs.nixlore.dev>
In-Reply-To: <121657@nixpkgs.nixlore.dev>
References: <121657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121657#issuecomment-1493206447
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The packages still have `demo` and `sample` folders.

The directory structure of `nixpkgs` changed since this PR is made.  Maybe we should rewrite this from scratch.
