From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] New python packages
Date: Sun, 08 Aug 2021 18:09:09 +0000
Message-ID: <133075.c894834252@nixpkgs.nixlore.dev>
In-Reply-To: <133075@nixpkgs.nixlore.dev>
References: <133075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133075#issuecomment-894834252
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > and just mention that eventually you will want 12
> 
> This is because the new dvc package required a whole bunch of new Python libs. It will not be useful to spread 12 "independent" commits.

Yes, but you can still add them individually, and then close the original "monster" PR once it has been piece-mealed
