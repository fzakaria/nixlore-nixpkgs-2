From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pandoc: binary copied to /nix/store and to /bin
Date: Fri, 16 Apr 2021 11:50:43 +0000
Message-ID: <119597.c821120526@nixpkgs.nixlore.dev>
In-Reply-To: <119597@nixpkgs.nixlore.dev>
References: <119597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119597#issuecomment-821120526
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I see. Yes, it looks like you had it installed globally (was this inside of a docker image?) by another means.
