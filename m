From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/modules: fix systemd start rate-limits
Date: Thu, 17 Sep 2020 01:31:36 +0000
Message-ID: <97512.c693753846@nixpkgs.nixlore.dev>
In-Reply-To: <97512@nixpkgs.nixlore.dev>
References: <97512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97512#issuecomment-693753846
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but StartLimitIntervalSec is definitely not

@lf- You're right, I had typod it in the linked comment and written `StartLimitIntervalSec` twice (thus making it inconsistent with the nixpkgs code I quoted there). I've fixed it now.
