From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa broke rendering in Chromium/Chrome/Electron
Date: Wed, 04 Oct 2023 09:46:59 +0000
Message-ID: <244742.c1746521171@nixpkgs.nixlore.dev>
In-Reply-To: <244742@nixpkgs.nixlore.dev>
References: <244742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244742#issuecomment-1746521171
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you certain this is the same bug or not another issue with Electron ongoing? I also noticed this, but this is different IME.

I think this is the same issue. The fedora thread links to [this thread](https://discussion.fedoraproject.org/t/latest-fedora-update-broke-google-chrome-and-some-extensions-ui/83295/3) and [this bug](https://bugs.chromium.org/p/chromium/issues/detail?id=1442633) which is very similar that it feels like the same issues I have seen. Also the mentioned workarounds like deleting the Cache directories fixed the issue everywhere.
