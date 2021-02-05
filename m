From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix #98209. Test all agda packages
Date: Fri, 05 Feb 2021 10:45:28 +0000
Message-ID: <98214.c773954136@nixpkgs.nixlore.dev>
In-Reply-To: <98214@nixpkgs.nixlore.dev>
References: <98214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98214#issuecomment-773954136
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would still be good to have a test for _all_ agda packages, not just each reverse dependency, in case we change something in the build system.

Would it suffice to treat packages depending on `Adga` as "all agda packages".
