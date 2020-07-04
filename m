From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildBazelPackage: add "fetchConfigured" for fetching only things required for the build
Date: Sat, 04 Jul 2020 23:49:57 +0000
Message-ID: <92302.c653824023@nixpkgs.nixlore.dev>
In-Reply-To: <92302@nixpkgs.nixlore.dev>
References: <92302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92302#issuecomment-653824023
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build gvisor python37Packages.dm-sonnet bazel-watcher python37Packages.tensorflow-probability python37Packages.tensorflow python37Packages.tensorflow-build_2
