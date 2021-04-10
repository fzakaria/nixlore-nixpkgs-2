From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: fix CVE-2021-23336
Date: Sat, 10 Apr 2021 13:56:13 +0000
Message-ID: <118403.c817140636@nixpkgs.nixlore.dev>
In-Reply-To: <118403@nixpkgs.nixlore.dev>
References: <118403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118403#issuecomment-817140636
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even though I agree with @FRidh's assessment that upstream shouldn't have merged the patch, I believe that we should go with (I believe) the majority of Linux distributions and apply this patch. We don't want our users to come across an unexpected difference to other distros.
If anyone agrees, please go ahead and merge.
