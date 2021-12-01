From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang-tools is broken (again)
Date: Wed, 01 Dec 2021 23:46:51 +0000
Message-ID: <146659.c984160212@nixpkgs.nixlore.dev>
In-Reply-To: <146659@nixpkgs.nixlore.dev>
References: <146659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146659#issuecomment-984160212
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, I think we can make that happen. Each release has its own staging branch for mass rebuilds, and this is a regression bugfix so I think it qualifies for a backport.
