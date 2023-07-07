From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Fri, 07 Jul 2023 04:00:39 +0000
Message-ID: <241741.c1624655514@nixpkgs.nixlore.dev>
In-Reply-To: <241741@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#issuecomment-1624655514
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found it! I forgot to remove the invocation to zig-packages after I removed it from the pr.
