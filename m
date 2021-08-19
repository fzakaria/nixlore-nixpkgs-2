From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel_4 fails to build on aarch64-darwin
Date: Thu, 19 Aug 2021 04:39:07 +0000
Message-ID: <134758.c901603961@nixpkgs.nixlore.dev>
In-Reply-To: <134758@nixpkgs.nixlore.dev>
References: <134758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134758#issuecomment-901603961
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`4.2.0` has a different m1 fix: https://github.com/bazelbuild/bazel/issues/13514, might be worth a shot.
