From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: bazel_3 -> bazel_4
Date: Sun, 24 Apr 2022 09:25:11 +0000
Message-ID: <170069.c1107801115@nixpkgs.nixlore.dev>
In-Reply-To: <170069@nixpkgs.nixlore.dev>
References: <170069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170069#issuecomment-1107801115
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build python3Packages.tensorflow python3Packages.tensorboard python3Packages.jaxlib gvisor envoy pythonPackages.tensorflow pythonPackages.tensorboard pythonPackages.jaxlib bazel-watcher
