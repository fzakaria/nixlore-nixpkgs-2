From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/eval-config: add buildPlatform attribute set
Date: Tue, 28 Mar 2023 16:35:39 +0000
Message-ID: <221624.c1487255659@nixpkgs.nixlore.dev>
In-Reply-To: <221624@nixpkgs.nixlore.dev>
References: <221624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221624#issuecomment-1487255659
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not a big fan of this because it works around two pretty bad related flaws in Flakes that should be fixed instead

It seems to be pretty decided that it is how it is with flakes, at least for now, until a new version of flakes is introduced. I am not sure if we should hope for some miracle and resolution of those issues or if we should just deal with flakes as they are. I can see the reasoning, but at the same time, I have to work with flakes as they are at the moment, and honestly I like flakes anyway.
