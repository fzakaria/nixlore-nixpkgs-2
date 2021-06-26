From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Bind mount for /etc/resolv.conf fails often
Date: Sat, 26 Jun 2021 07:55:28 +0000
Message-ID: <126234.c868964795@nixpkgs.nixlore.dev>
In-Reply-To: <126234@nixpkgs.nixlore.dev>
References: <126234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126234#issuecomment-868964795
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another update: After playing around with this and trying to fix the issue - I'm now getting a new issue, unrelated to this one.

No games will launch in steam from my dGPU, but all will work fine on my iGPU with a horrid performance. This isn't a system wide issue, since minecraft and glxgears still seem to start on my dGPU.
I know that this is not on the topic of this issue (i'll maybe open a issue another time), but they must have something to do with each other.
