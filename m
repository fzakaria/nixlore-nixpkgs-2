From: "HexSleeves" <HexSleeves@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manix: 0.6.3 -> 0.7.1
Date: Thu, 12 Oct 2023 17:30:26 +0000
Message-ID: <260061.c1760053672@nixpkgs.nixlore.dev>
In-Reply-To: <260061@nixpkgs.nixlore.dev>
References: <260061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260061#issuecomment-1760053672
X-GitHub-Login: HexSleeves
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I read through the doc and followed the instructions. Would you care to elaborate on what I missed? I assume something big by the hostility
>
>
>
> https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions
>
>
>
> - Create a commit for each logical unit.
>
> - Format the commit messages in the following way:
>
>
>
> > (pkg-name | nixos/<module>): (from -> to | init at version | refactor | etc)
>
> > (Motivation for change. Link to release notes. Additional information.)
>
>
>
> More detailed:
>
>
>
> - A commit for adding yourself as a new maintainer, formatted as
>
>
>
> ```
> 
> maintainers: add lecoqjacob
> 
> ```
>
>
>
> - A commit for the change on the package expression itself, formatted as:
>
>
>
> ```
> 
> manix: 0.6.3 -> 0.7.1
> 
> ```
>
>

Thank you. I'll close this issue and restart
