From: "howarddo2208" <howarddo2208@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: darktable LLVM Clang C and C++ compiler version 11.1.0 is too old and is unsupported.
Date: Thu, 03 Aug 2023 17:17:21 +0000
Message-ID: <246964.c1664350366@nixpkgs.nixlore.dev>
In-Reply-To: <246964@nixpkgs.nixlore.dev>
References: <246964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246964#issuecomment-1664350366
X-GitHub-Login: howarddo2208
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How can I do that? My MacBook clang version is already 14, but it only uses 11 while running this, I don't know much about home-manager.
```console
❯ clang --version
Apple clang version 14.0.3 (clang-1403.0.22.14.1)
Target: x86_64-apple-darwin22.5.0
Thread model: posix
InstalledDir: /Library/Developer/CommandLineTools/usr/bin
```
here's [my config](https://github.com/howarddo2208/nixfiles)
