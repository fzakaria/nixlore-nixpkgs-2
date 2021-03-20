From: "mbrgm" <mbrgm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appdaemon: fix astral dependency
Date: Sat, 20 Mar 2021 10:08:35 +0000
Message-ID: <116777.c803283673@nixpkgs.nixlore.dev>
In-Reply-To: <116777@nixpkgs.nixlore.dev>
References: <116777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116777#issuecomment-803283673
X-GitHub-Login: mbrgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we use the patches from [AppDaemon/appdaemon#1168](https://github.com/AppDaemon/appdaemon/pull/1168) instead?

Sure... however upstream author is planning to release a new version soon (https://github.com/AppDaemon/appdaemon/issues/1217) and my motivation to rebase the patch you mentioned and re-author this PR is quite low regarding it would only be effective for a few days and I have a solution in place already. So I'd either stay with this fix or close the PR to wait for the new appdaemon version.
