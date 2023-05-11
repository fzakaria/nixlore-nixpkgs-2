From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_5: 5.4.0->5.4.1
Date: Thu, 11 May 2023 01:49:38 +0000
Message-ID: <227432.c1543162284@nixpkgs.nixlore.dev>
In-Reply-To: <227432@nixpkgs.nixlore.dev>
References: <227432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227432#issuecomment-1543162284
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build python3Packages.tensorflow
@ofborg build python3Packages.tensorflowWithCuda
@ofborg build envoy
@ofborg build bazel-watcher
@ofborg build python3Packages.jaxlib
@ofborg build python3Packages.jaxlibWithCuda
