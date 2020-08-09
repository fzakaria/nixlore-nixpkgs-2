From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/redmine mercurial integration is broken
Date: Sun, 09 Aug 2020 12:21:53 +0000
Message-ID: <94949.c671045326@nixpkgs.nixlore.dev>
In-Reply-To: <94949@nixpkgs.nixlore.dev>
References: <94949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94949#issuecomment-671045326
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think's fine to carry a patch until upstream fixes things if these two things are met:
* upstream is already aware of the patch - done 
* our patch contains reference to the upstream bug report - not done, left you a suggestion in the PR - see https://github.com/NixOS/nixpkgs/pull/94999#discussion_r467577388
