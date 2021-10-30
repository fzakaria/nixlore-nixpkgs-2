From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "coreutils: 8.32 -> 9.0" for darwin only
Date: Sat, 30 Oct 2021 03:46:19 +0000
Message-ID: <142836.c955139648@nixpkgs.nixlore.dev>
In-Reply-To: <142836@nixpkgs.nixlore.dev>
References: <142836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142836#issuecomment-955139648
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm referring to testing the go/rust issues we didn't notice originally, but you noticed on staging-next that resulted in this revert. I didn't encounter those myself but if you can confirm that they're no longer an issue, we can un-revert this, right?
