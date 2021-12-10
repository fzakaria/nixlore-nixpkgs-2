From: "peperunas" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ccache` from `pkgs.pkgsCross.gnu32` fails tests on a x86-64 host
Date: Fri, 10 Dec 2021 09:35:36 +0000
Message-ID: <149880.c990779795@nixpkgs.nixlore.dev>
In-Reply-To: <149880@nixpkgs.nixlore.dev>
References: <149880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149880#issuecomment-990779795
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I did a quick test using `ccache` in this configuration. I am not using it anymore and, as you mentioned, it probably was some kind of misconfiguration on my side. I will re-open the issue in case this is actually an issue.

As a side note, @r-burns that's what I was doing but I had to cross-compile in the end. Thanks for the suggestion!

Sorry for bothering you and thank you for your prompt response!
