From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aisleriot: 3.22.9 -> 3.22.11
Date: Mon, 17 Aug 2020 15:41:44 +0000
Message-ID: <95671.c674956202@nixpkgs.nixlore.dev>
In-Reply-To: <95671@nixpkgs.nixlore.dev>
References: <95671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95671#issuecomment-674956202
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, looks like there is ton of the following messages at the end of the build now:

```
patchelf: cannot find section '.dynstr'. The input file is most likely statically linked
```
