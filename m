From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: 2.33-59 -> 2.33-62
Date: Sun, 26 Dec 2021 18:46:33 +0000
Message-ID: <152235.c1001226742@nixpkgs.nixlore.dev>
In-Reply-To: <152235@nixpkgs.nixlore.dev>
References: <152235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152235#issuecomment-1001226742
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's what I meant, yes. This here PR includes a fix for CVE-2021-27645 and maybe some other vulnerabilities. Which is why I added the `1.severity: security` label.
