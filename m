From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel: 3.3.1 -> 3.7.2
Date: Fri, 04 Dec 2020 07:13:07 +0000
Message-ID: <105439.c738611989@nixpkgs.nixlore.dev>
In-Reply-To: <105439@nixpkgs.nixlore.dev>
References: <105439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105439#issuecomment-738611989
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @uri-canva!

@SuperSandro2000 How should we proceed? I can add a comment above the `broken = isDarwin` setting that it should be removed once #105573 is fixed (I'll re-phrase the ticket that it is about a general problem, not only libmodplug).
