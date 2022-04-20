From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Pgadmin update 6.8, fix build breakage on master
Date: Wed, 20 Apr 2022 19:45:03 +0000
Message-ID: <169370.c1104391448@nixpkgs.nixlore.dev>
In-Reply-To: <169370@nixpkgs.nixlore.dev>
References: <169370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169370#issuecomment-1104391448
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks @FRidh for the pointer to overrideScope ! (Maybe it is worthwhile adding that to the manual..) and to @teto for the initial bug report.

Actually, it's not there because it doesn't work or give you a `buildEnv/withPackages`. I see you worked around that now.
