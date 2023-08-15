From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.respx: 0.20.1 -> 0.20.2
Date: Tue, 15 Aug 2023 10:24:47 +0000
Message-ID: <248870.c1678721975@nixpkgs.nixlore.dev>
In-Reply-To: <248870@nixpkgs.nixlore.dev>
References: <248870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248870#issuecomment-1678721975
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this PR can go to master, but past bumps seem to have gone to staging.

Usually all `httpx`-related packages are updated together. Then it fges to `staging` as there are a lot of rebuilds. 

`anthropic` was fixed with https://github.com/NixOS/nixpkgs/pull/248354
