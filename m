From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Mon, 07 Jun 2021 09:42:45 +0000
Message-ID: <122608.c855778695@nixpkgs.nixlore.dev>
In-Reply-To: <122608@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#issuecomment-855778695
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've just had a call. The plan is to work on an automatic algorithm before working on the DSL and documentation, because those may be affected by this work.
I don't expect many changes to dockerTools in the short term, although Adrian has experienced some merge conflicts during the past month. Last month has been busier than usual; possibly because of the release. If more than usual PRs show up again, I will reconsider this. (And I'll keep this PR in mind when other PRs come in)
