From: "flosse" <flosse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spacenav module does not work in Blender
Date: Sun, 27 Aug 2023 18:18:32 +0000
Message-ID: <230295.c1694730217@nixpkgs.nixlore.dev>
In-Reply-To: <230295@nixpkgs.nixlore.dev>
References: <230295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230295#issuecomment-1694730217
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tried `hardware.spacenavd.enable = true` and it does not work, no matter in which application.
Running `sudo spacenavd` solves the problem, but I actually expect the mouse to work the moment i plug it in.

@Sohalt could you help?
