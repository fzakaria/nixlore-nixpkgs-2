From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 85: gperftools-2.7: 1 advisory [7.5]
Date: Thu, 18 Jun 2020 17:23:27 +0000
Message-ID: <90817.c646195877@nixpkgs.nixlore.dev>
In-Reply-To: <90817@nixpkgs.nixlore.dev>
References: <90817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90817#issuecomment-646195877
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Leak of at most 8 bytes of memory, over the whole execution time... and it got a CVE number :roll_eyes: 
https://github.com/gperftools/gperftools/issues/1013
