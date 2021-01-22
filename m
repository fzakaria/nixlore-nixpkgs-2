From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ammonite: Add installCheckPhase
Date: Fri, 22 Jan 2021 20:08:45 +0000
Message-ID: <110517.c765655873@nixpkgs.nixlore.dev>
In-Reply-To: <110517@nixpkgs.nixlore.dev>
References: <110517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110517#issuecomment-765655873
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's possible that there's an infinite loop here, but I'm not sure if that's really true or if so, why. I've had this build running for about 2 hours at 100% CPU usage, and it's still going.
