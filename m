From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kde-gear: 22.08.3 -> 22.12.0
Date: Fri, 09 Dec 2022 19:52:16 +0000
Message-ID: <205149.c1344724308@nixpkgs.nixlore.dev>
In-Reply-To: <205149@nixpkgs.nixlore.dev>
References: <205149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205149#issuecomment-1344724308
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Should I target another branch with this?
> 
> No, master is perfect.
> 
> Why do we need the mlt bump? I rebuild my system yesterday with this and things worked for me.

There was a package that needed 7.10.0+, I think it was the video editor.
