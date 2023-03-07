From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel_6: 6.0.0 -> 6.1.0
Date: Tue, 07 Mar 2023 22:08:41 +0000
Message-ID: <220005.c1458940886@nixpkgs.nixlore.dev>
In-Reply-To: <220005@nixpkgs.nixlore.dev>
References: <220005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220005#issuecomment-1458940886
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests are failing for `x86_64-darwin` but the derivation itself is ok. The test failures might be preexisting, at least I think they were there last time we updated `bazel_6`.
