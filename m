From: "ajmasia" <ajmasia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: insync-v3 server doesn't seem to start
Date: Tue, 15 Mar 2022 21:24:36 +0000
Message-ID: <139728.c1068487313@nixpkgs.nixlore.dev>
In-Reply-To: <139728@nixpkgs.nixlore.dev>
References: <139728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139728#issuecomment-1068487313
X-GitHub-Login: ajmasia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using nixpkgs pinned at [b49473e](https://github.com/NixOS/nixpkgs/commit/b49473e6679c733f917254b786bfac42339875eb), I've been able to successfully run insync version `3.3.5.40925` (the version currently in nixpkgs) and version `3.6.1.50206` (latest available version).
> 
> This suggests that there was an update elsewhere in nixpkgs that wasn't backwards-compatible with insync. Pinning nixpkgs works for now, but it's not a long-term fix. Maybe we can try to identify which libraries need to be pinned and explicitly pin those? Or maybe use binaries targeting a distribution which is more up-to-date?

Hi @dereklhansen, how can I test this pinned version? Thanks!
