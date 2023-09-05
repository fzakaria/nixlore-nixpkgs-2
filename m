From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] spdlog: 1.11.0 -> 1.12.0
Date: Tue, 05 Sep 2023 16:15:01 +0000
Message-ID: <250435.c1706937048@nixpkgs.nixlore.dev>
In-Reply-To: <250435@nixpkgs.nixlore.dev>
References: <250435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250435#issuecomment-1706937048
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The or-tools failure is related to protobuf.
> 
> And have you touched protobuf in this PR? Or do you think I can find `or-tools` broken in hydra and on branch `master` as well? I mean, is this failure is related to this PR?

It is broken on master. I would link to it but hydra is down.
