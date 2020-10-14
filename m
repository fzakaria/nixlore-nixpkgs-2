From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stale bot: tune up a little
Date: Wed, 14 Oct 2020 02:00:49 +0000
Message-ID: <100460.c708107562@nixpkgs.nixlore.dev>
In-Reply-To: <100460@nixpkgs.nixlore.dev>
References: <100460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100460#issuecomment-708107562
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't we just experiment for a while, and if there is bad feedback, roll it back? @ryantm please feel entitled to make the final call, if this can't proceed within reasonable effort, rather let's close this.

@zowoq I think the [accepted formulation](https://github.com/NixOS/rfcs/blame/master/rfcs/0051-mark-stale-issues.md#L34-L35) makes it almost explicit to open for experiment:

> **Start by** using the following `.github/stale.yml` configurationfile:

(**bold** not in original text)
