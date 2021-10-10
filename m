From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinycc: fix build on darwin
Date: Sun, 10 Oct 2021 02:40:29 +0000
Message-ID: <100748.c939395098@nixpkgs.nixlore.dev>
In-Reply-To: <100748@nixpkgs.nixlore.dev>
References: <100748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100748#issuecomment-939395098
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siraben still interested?

We''ll need to update tinycc to get it working with the upcoming glibc 2.34 bump. Upstream is going strong with no tags in sight so I think a bump to unstable is overdue.

Happy to open a new PR for this if you'd prefer to hand it off.
