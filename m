From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan: fix build after python3Packages updates
Date: Sat, 03 Jul 2021 18:48:06 +0000
Message-ID: <129137.c873453103@nixpkgs.nixlore.dev>
In-Reply-To: <129137@nixpkgs.nixlore.dev>
References: <129137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129137#issuecomment-873453103
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM generally, but I think there is a way to fix collisions. Will check.

I'd be very happy have a fix for the collisions! (I implemented the workaround with using six-1.16.0 as I didn't see your message before after I made the change.)
