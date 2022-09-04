From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: CEMU
Date: Sun, 04 Sep 2022 08:38:15 +0000
Message-ID: <188187.c1236289500@nixpkgs.nixlore.dev>
In-Reply-To: <188187@nixpkgs.nixlore.dev>
References: <188187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188187#issuecomment-1236289500
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but now it tries to find glslang

Try with this one https://github.com/microsoft/vcpkg/blob/master/ports/glslang/glslang-config.cmake
So many libs without `*-config.cmake` or `*.pc`  :cry:
