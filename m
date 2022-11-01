From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lttng-modules broken on latest kernel
Date: Tue, 01 Nov 2022 13:37:00 +0000
Message-ID: <148558.c1298521315@nixpkgs.nixlore.dev>
In-Reply-To: <148558@nixpkgs.nixlore.dev>
References: <148558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148558#issuecomment-1298521315
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`linuxPackages.lttng-modules` (linux-5.15) builds now in branch master and release-22.05.

(The latest linux lttng-modules *now* is still broken (linux 6.x), but I think we must create a new issue for that, or else this issue will be very confusing over time.)
