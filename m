From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublime-merge: askpass bug fix
Date: Thu, 25 Jun 2020 15:45:40 +0000
Message-ID: <90685.c649635673@nixpkgs.nixlore.dev>
In-Reply-To: <90685@nixpkgs.nixlore.dev>
References: <90685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90685#issuecomment-649635673
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Final nitpick and then it's good to merge, could you change the commit message for the version bump to:
> > ```
> > sublime-merge: 2011 -> 2022
> > ```
> 
> Absolutely, though is there a preferred way to indicate that it's just the dev version that's updating, not the stable version? Or does it not matter?

Since `sublime-merge-dev` is an attribute:

```
sublime-merge-dev: 2011 -> 2022
```

Sorry for messing up the example message.
