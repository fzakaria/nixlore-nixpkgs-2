From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: add withIasl option
Date: Wed, 01 Feb 2023 05:39:57 +0000
Message-ID: <213825.c1411495868@nixpkgs.nixlore.dev>
In-Reply-To: <213825@nixpkgs.nixlore.dev>
References: <213825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213825#issuecomment-1411495868
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`./buildgcc: line 940: ./getopt: Text file busy`
Sounds like a race condition.
