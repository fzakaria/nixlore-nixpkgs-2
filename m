From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xgboost: checkPhase demands GPUs when built with cudaSupport
Date: Fri, 08 Apr 2022 22:54:14 +0000
Message-ID: <167931.c1093443476@nixpkgs.nixlore.dev>
In-Reply-To: <167931@nixpkgs.nixlore.dev>
References: <167931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167931#issuecomment-1093443476
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably. Not sure when I can have a look
Also, I think we could start implementing GPU tests as nixosTests.
We'd have to run them ourselves, of course.
