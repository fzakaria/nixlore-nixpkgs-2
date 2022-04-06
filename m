From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_*: don't force gcc8 on aarch64-linux
Date: Wed, 06 Apr 2022 12:25:31 +0000
Message-ID: <167517.c1090208134@nixpkgs.nixlore.dev>
In-Reply-To: <167517@nixpkgs.nixlore.dev>
References: <167517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167517#issuecomment-1090208134
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1.16 is EOL

Are there any plans on removing it before 22.05 or is that infeasible?

> we can just drop it for 1.18 and leave the others as they are

done. I just want this to be fixed going forward. IMO keeping the status quo for the old versions is fine.
