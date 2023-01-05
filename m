From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: make the build reproducible
Date: Thu, 05 Jan 2023 12:58:47 +0000
Message-ID: <208103.c1372184674@nixpkgs.nixlore.dev>
In-Reply-To: <208103@nixpkgs.nixlore.dev>
References: <208103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208103#issuecomment-1372184674
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > neovim tests seems to have issues on master too
> 
> Those should be fixed and not be ignored.

I created #209157 for those - I agree they should be fixed, but I disagree that we should block this PR because of a likely unrelated problem that already existed on master.
