From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 5.2.0 -> 5.3.2
Date: Thu, 03 Nov 2022 02:27:33 +0000
Message-ID: <198016.c1301574294@nixpkgs.nixlore.dev>
In-Reply-To: <198016@nixpkgs.nixlore.dev>
References: <198016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198016#issuecomment-1301574294
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bazel-watcher` fails to build on `x86_64-darwin`, but it's the same issue that is already present on master: https://hydra.nixos.org/job/nixpkgs/trunk/bazel-watcher.x86_64-darwin.
