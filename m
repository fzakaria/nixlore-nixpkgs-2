From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mongodb: fix running initialScript without a set root password
Date: Sat, 19 Dec 2020 18:38:00 +0000
Message-ID: <99037.r555960555@nixpkgs.nixlore.dev>
In-Reply-To: <99037@nixpkgs.nixlore.dev>
References: <99037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99037#pullrequestreview-555960555
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me, thanks! OfBorg (our CI) is currently down, I will merge this once its back up and the checks are green. Please remind me if I forget.

I am sorry that this sat around unnoticed for so long. We have a bit of a problem with our PR backlog. Things get missed sometimes. You could give [marvin](https://github.com/timokau/marvin-mk2) (experimental) a try in your future PRs. You could even try it here, it will automatically remind me about this PR in three days if you post a message containing

```
/marvin opt-in
/status awaiting_reviewer
```

Reviewed-by: timokau <timokau@users.noreply.github.com>
