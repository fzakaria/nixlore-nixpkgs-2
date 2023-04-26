From: "dmivankov" <dmivankov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_5: 5.4.0->5.4.1
Date: Wed, 26 Apr 2023 12:41:44 +0000
Message-ID: <227432.c1523355126@nixpkgs.nixlore.dev>
In-Reply-To: <227432@nixpkgs.nixlore.dev>
References: <227432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227432#issuecomment-1523355126
X-GitHub-Login: dmivankov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build python3Packages.tensorflow
@ofborg build python3Packages.tensorflowWithCuda
@ofborg build envoy
@ofborg build bazel-watcher
@ofborg build python3Packages.jaxlib
@ofborg build python3Packages.jaxlibWithCuda
