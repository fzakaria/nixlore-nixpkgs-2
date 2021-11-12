From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel_4 fails to build on aarch64-darwin
Date: Fri, 12 Nov 2021 06:31:19 +0000
Message-ID: <134758.c966859355@nixpkgs.nixlore.dev>
In-Reply-To: <134758@nixpkgs.nixlore.dev>
References: <134758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134758#issuecomment-966859355
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have Monterey and I can reproduce the `protoc` error in https://github.com/NixOS/nixpkgs/issues/134758#issuecomment-940384499.
@liji-canva has Big Sur and cannot reproduce it, it builds correctly for him (minus the tests).
