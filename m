From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotifyd: 0.3.4 -> 0.3.5
Date: Sat, 13 May 2023 06:49:30 +0000
Message-ID: <227382.c1546546964@nixpkgs.nixlore.dev>
In-Reply-To: <227382@nixpkgs.nixlore.dev>
References: <227382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227382#issuecomment-1546546964
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay, I totally forgot about this PR
>but is there a reason we don't enable withMpris by default? 

I think there is none. I've enabled mpris by default.

>Builds on Mac OS, but I get the following error:

I tested it on Darwin. I think you forgot to start spotifyd with your credentials.
