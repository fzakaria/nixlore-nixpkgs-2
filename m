From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duplicacy: 2.3.0 -> 2.7.2
Date: Tue, 29 Dec 2020 15:52:08 +0000
Message-ID: <107767.c752131974@nixpkgs.nixlore.dev>
In-Reply-To: <107767@nixpkgs.nixlore.dev>
References: <107767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107767#issuecomment-752131974
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My bad. I reformatted the commit message.
> 
> Thanks for the reviews !

The title was changed, but the commit is the same. Need to do:
```
git commit --amend
# edit subject line
# save
git push ... ... --force
```
