From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nifi: 1.22.0 -> 1.23.0
Date: Sun, 13 Aug 2023 11:50:32 +0000
Message-ID: <248702.c1676334830@nixpkgs.nixlore.dev>
In-Reply-To: <248702@nixpkgs.nixlore.dev>
References: <248702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248702#issuecomment-1676334830
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should have
> 
> ```
> sourceProvenance = with sourceTypes; [ binaryBytecode ];
> ```

Done, thanks.
