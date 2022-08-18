From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Load user's login shell environment for graphical sessions
Date: Thu, 18 Aug 2022 08:32:13 +0000
Message-ID: <187191.c1219191059@nixpkgs.nixlore.dev>
In-Reply-To: <187191@nixpkgs.nixlore.dev>
References: <187191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187191#issuecomment-1219191059
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was actually the next thing I wanted to tackle.
I'll make a PR but I have to check if the SHELL variable is set and available if the script is run with sh on NixOS
