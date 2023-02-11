From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lld_14 with clang_14 cannot use libstdc++.so.6: cannot open shared object file: No such file or directory
Date: Sat, 11 Feb 2023 13:52:20 +0000
Message-ID: <215260.c1426776063@nixpkgs.nixlore.dev>
In-Reply-To: <215260@nixpkgs.nixlore.dev>
References: <215260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215260#issuecomment-1426776063
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does `staging-next` branch work for you? Chances are it is fixed by https://github.com/NixOS/nixpkgs/pull/213185
