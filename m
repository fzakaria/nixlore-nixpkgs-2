From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydrus: v520 -> v530 https://github.com/hydrusnetwork/hydrus/releases/tag/v530
Date: Thu, 01 Jun 2023 13:00:31 +0000
Message-ID: <235378.c1572011248@nixpkgs.nixlore.dev>
In-Reply-To: <235378@nixpkgs.nixlore.dev>
References: <235378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235378#issuecomment-1572011248
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the PR!

I (as the main hydrus maintainer) have a branch where I try to update hydrus continually, but the past few releases have been quite unstable, with the latest issue being a hard crash on nixos when viewing a gif with the default settings, which is why no updates have been pushed in a while.

I'm talking with upstream to see if we can figure out why, but if nothing comes of it I'll just post the PR anyways (which also includes some updated dependencies, and switching qt backend)
