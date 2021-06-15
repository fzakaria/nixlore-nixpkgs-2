From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow: 2.4.1 -> 2.5.0
Date: Tue, 15 Jun 2021 13:27:36 +0000
Message-ID: <125328.c861497375@nixpkgs.nixlore.dev>
In-Reply-To: <125328@nixpkgs.nixlore.dev>
References: <125328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125328#issuecomment-861497375
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying this, I'm getting
```
ERROR: /build/source/WORKSPACE:23:14: no such package '@com_github_grpc_grpc//src/compiler': BUILD file not found in directory 'src/compiler' of external repository @com_github_grpc_grpc. Add a BUILD file to a directory to mark it as a package. and referenced by '//external:grpc_cpp_plugin'
```
