From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lld_14 with clang_14 cannot use libstdc++.so.6: cannot open shared object file: No such file or directory
Date: Thu, 09 Feb 2023 14:19:05 +0000
Message-ID: <215260.c1424263147@nixpkgs.nixlore.dev>
In-Reply-To: <215260@nixpkgs.nixlore.dev>
References: <215260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215260#issuecomment-1424263147
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed that this regression was introduced between 2caf4ef5005ecc68141ecb4aac271079f7371c44 and 06999209d7a0043d4372e38f57cffae00223d592
