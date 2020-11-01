From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] linux: add flavor metadata
Date: Sun, 01 Nov 2020 21:10:34 +0000
Message-ID: <102208.c720151966@nixpkgs.nixlore.dev>
In-Reply-To: <102208@nixpkgs.nixlore.dev>
References: <102208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102208#issuecomment-720151966
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still needed to mark the related modules as broken, but didn't like that we didn't have good primitives around specifying kernel version ranges, or "variants".

work was done in #102209
