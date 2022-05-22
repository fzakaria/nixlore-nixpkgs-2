From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzip3: init at 1.1.3
Date: Sun, 22 May 2022 15:57:11 +0000
Message-ID: <173709.c1133925245@nixpkgs.nixlore.dev>
In-Reply-To: <173709@nixpkgs.nixlore.dev>
References: <173709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173709#issuecomment-1133925245
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124 Do you have an idea how to fix
```
ld: warning: ignoring file src/bzip3-main.o, building for macOS-x86_64 but attempting to link with file built for unknown-unsupported file format ( 0xDE 0xC0 0x17 0x0B 0x00 0x00 0x00 0x00 0x14 0x00 0x00 0x00 0x38 0xAF 0x00 0x00 )
```
?
