From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenMW not launching
Date: Sat, 09 Sep 2023 09:23:06 +0000
Message-ID: <252760.c1712467026@nixpkgs.nixlore.dev>
In-Reply-To: <252760@nixpkgs.nixlore.dev>
References: <252760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252760#issuecomment-1712467026
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late reply, I suspect this is because the Darwin folk broke it in https://github.com/NixOS/nixpkgs/pull/220750. Strange that no one reported it before though ...
There is an update going on in https://github.com/NixOS/nixpkgs/pull/245433 which should fix it, but it's stalling.
