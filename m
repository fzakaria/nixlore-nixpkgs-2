From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _9base: init at unstable-2019-09-11
Date: Tue, 14 Mar 2023 14:04:51 +0000
Message-ID: <214932.c1468166040@nixpkgs.nixlore.dev>
In-Reply-To: <214932@nixpkgs.nixlore.dev>
References: <214932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214932#issuecomment-1468166040
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to hopefully resolve the aarch64 issues that ofborg ran into (both linux and darwin).
Made it actually cross compile.

Still need to think about doing prefixing or dealing with the /yacc dir or /etc/rcmain
