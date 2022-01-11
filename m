From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python*Packages.unittest2: mark as disabled for python310 and onwards
Date: Tue, 11 Jan 2022 20:29:42 +0000
Message-ID: <154264.c1010335225@nixpkgs.nixlore.dev>
In-Reply-To: <154264@nixpkgs.nixlore.dev>
References: <154264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154264#issuecomment-1010335225
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I would rather have `python310Packages.unittest2` return `null`, as addition of it is a hard failure.

I don't know how to implement that, but I think that sounds like a great solution as well
