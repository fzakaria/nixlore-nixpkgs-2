From: "vrinek" <vrinek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq fails to open external links
Date: Tue, 28 Feb 2023 11:13:04 +0000
Message-ID: <218471.c1447996302@nixpkgs.nixlore.dev>
In-Reply-To: <218471@nixpkgs.nixlore.dev>
References: <218471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218471#issuecomment-1447996302
X-GitHub-Login: vrinek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll take a look into it, but I remember that Logseq from https://github.com/NixOS/nixpkgs/commit/63f96b8e028fa93e63722a41e13d8d35b059a388 does not work with Logseq Sync.

I'll revert the changes and see if this fixes the issue.

@LoveIsGrief when you have the time, please shoot me some instructions how to publish a graph. I want to run some tests and see if I can make it work.
