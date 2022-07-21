From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: redis-7.0.4 build failure
Date: Thu, 21 Jul 2022 13:00:13 +0000
Message-ID: <182088.c1191456129@nixpkgs.nixlore.dev>
In-Reply-To: <182088@nixpkgs.nixlore.dev>
References: <182088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182088#issuecomment-1191456129
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you've run into some flaky tests. I saw the same, but the builds seem to succeed on hydra.

Which is something still worth looking in to, but probably not an immediate problem.
