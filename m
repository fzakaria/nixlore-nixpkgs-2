From: "rrix" <rrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] beets-bandcamp: init at 2022-06-07
Date: Fri, 24 Jun 2022 22:49:27 +0000
Message-ID: <176978.c1166016175@nixpkgs.nixlore.dev>
In-Reply-To: <176978@nixpkgs.nixlore.dev>
References: <176978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176978#issuecomment-1166016175
X-GitHub-Login: rrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a big fan of this `propagateBeets` pattern i introduced but it does work to allow both beetcamp cli and beetcamp "as beets plugin" to work side by side.
