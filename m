From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clangStdenv can't produce c++ binaries on x86_64-linux
Date: Tue, 30 Nov 2021 20:49:38 +0000
Message-ID: <147342.c983008745@nixpkgs.nixlore.dev>
In-Reply-To: <147342@nixpkgs.nixlore.dev>
References: <147342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147342#issuecomment-983008745
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The toolchain was using CMake, I'll try to come up with a minimum example
