From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Fri, 28 Jan 2022 06:56:45 +0000
Message-ID: <102547.c1023937771@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-1023937771
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no, if you look at the git blame of the function, you notice that it hasn't really changed in the past 7 years besides https://github.com/alsa-project/alsa-lib/commit/b2a4272ecb40d84556d8e043d0b6e89439acbc33, which appears to finish the ability to use relative paths for plugins, which is related to this problem, but I don't know how to use/apply it.
