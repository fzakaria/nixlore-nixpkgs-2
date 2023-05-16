From: "f2k1de" <f2k1de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iodine: unstable-2019-09-27 -> 0.8.0
Date: Tue, 16 May 2023 19:03:21 +0000
Message-ID: <227781.c1550205946@nixpkgs.nixlore.dev>
In-Reply-To: <227781@nixpkgs.nixlore.dev>
References: <227781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227781#issuecomment-1550205946
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pretty sure `patchPhase` should be updated as well. Newer versions of iodine seem to use `ROUTEPATH` definition. https://github.com/yarrick/iodine/blob/607b9d3be12341d4b0a8e25990e2b4a6240346ae/src/tun.c#L43

Thanks, good point, I have it included now.
