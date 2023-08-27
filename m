From: "transgirllucy" <transgirllucy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: rinetd
Date: Sun, 27 Aug 2023 11:09:28 +0000
Message-ID: <251766.c1694638318@nixpkgs.nixlore.dev>
In-Reply-To: <251766@nixpkgs.nixlore.dev>
References: <251766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251766#issuecomment-1694638318
X-GitHub-Login: transgirllucy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

configure

```
[mrtuxa@computer:~/pkgs/rinetd]$ ./configure 
checking for a BSD-compatible install... /run/current-system/sw/bin/install -c
checking whether build environment is sane... yes
checking for a race-free mkdir -p... /run/current-system/sw/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking whether UID '1000' is supported by ustar format... yes
checking whether GID '100' is supported by ustar format... yes
checking how to create a ustar tar archive... gnutar
checking for gcc... no
checking for cc... no
checking for cl.exe... no
checking for clang... clang
checking whether the C compiler works... no
configure: error: in `/home/mrtuxa/pkgs/rinetd':
configure: error: C compiler cannot create executables
See `config.log' for more details
```
