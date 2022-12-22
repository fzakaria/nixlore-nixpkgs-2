From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/slurm: rewrite module to RFC 0042 style settings
Date: Thu, 22 Dec 2022 11:36:42 +0000
Message-ID: <161815.c1362734974@nixpkgs.nixlore.dev>
In-Reply-To: <161815@nixpkgs.nixlore.dev>
References: <161815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161815#issuecomment-1362734974
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius There seems to be a bug that causes an infinite recursion which still needs to be fixed. However, due to the lack of feedback I did not prioritize working on it lately. It would also be good to get some feedback on the "settings" conversion.
I will pick this up again and hopefully we can include in the 23.05 release.
