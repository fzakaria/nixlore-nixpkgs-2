From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydra-unstable: 2020-09-02 -> 2020-10-20
Date: Thu, 22 Oct 2020 10:08:52 +0000
Message-ID: <98973.c714386028@nixpkgs.nixlore.dev>
In-Reply-To: <98973@nixpkgs.nixlore.dev>
References: <98973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98973#issuecomment-714386028
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I'd be in favor of porting this to 20.09 as this contains a fix for declarative jobsets. To achieve this, I'd have to backport your last `nixUnstable` bump as well. Are you fine with that?
