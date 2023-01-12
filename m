From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add enableCopyLibGccHack
Date: Thu, 12 Jan 2023 02:44:29 +0000
Message-ID: <210112.c1379741531@nixpkgs.nixlore.dev>
In-Reply-To: <210112@nixpkgs.nixlore.dev>
References: <210112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210112#issuecomment-1379741531
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Proof of concept of removing the hack completely [here](https://github.com/tpwrules/nixpkgs/compare/d4513957f671620cbc768cd2b823139f105921e3...tpwrules:nixpkgs:c9d529c0c6e0e145a71f5b84f00ca543aec62517?expand=1). Can you point me to the commit which puts `libgcc_s.so` in a separate output?
