From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: fix build with Darwin sandbox enabled
Date: Fri, 26 May 2023 03:14:32 +0000
Message-ID: <234119.c1563758389@nixpkgs.nixlore.dev>
In-Reply-To: <234119@nixpkgs.nixlore.dev>
References: <234119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234119#issuecomment-1563758389
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didn't know `sandboxProfile` worked with `sandbox = true` (as opposed to `relaxed`)!

I don’ think it does. I’m using `sandbox = relaxed`. I guess I’ve gotten lazy about updating the message to reflect that I’m using `relaxed` instead of `true`. 😅
