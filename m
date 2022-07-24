From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hedgedoc: fix editor crashing
Date: Sun, 24 Jul 2022 10:20:27 +0000
Message-ID: <182643.c1193288277@nixpkgs.nixlore.dev>
In-Reply-To: <182643@nixpkgs.nixlore.dev>
References: <182643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182643#issuecomment-1193288277
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you use the website to make this PR?

Probably something off in Refinded GitHub.



> I tried your branch locally and it works. I also tried to replace `npm run build` with `yarn build` and works as well.

I tried that, too and it didn't out of the box. yarn is a bit more tricky to handle and run offline so I would ignore it for now. As mentioned earlier this just runs the build script and the program that is used shouldn't matter.
