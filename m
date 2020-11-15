From: "RonanMacF" <RonanMacF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add additional vim plugins
Date: Sun, 15 Nov 2020 11:18:31 +0000
Message-ID: <103828.c727553668@nixpkgs.nixlore.dev>
In-Reply-To: <103828@nixpkgs.nixlore.dev>
References: <103828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103828#issuecomment-727553668
X-GitHub-Login: RonanMacF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> did you meant to do the sacc commit?
> 
> you can remove it by doing:
> 
> ```
> git rebase -i HEAD~10
> # drop first commit
> git push .. ... --force
> ```

Weird, don't know how the got in there, ill drop it now and repush. Thanks for catching
