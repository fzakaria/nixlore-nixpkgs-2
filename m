From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: add elfutils to fhsenv
Date: Sat, 18 Feb 2023 20:37:27 +0000
Message-ID: <216883.c1435764256@nixpkgs.nixlore.dev>
In-Reply-To: <216883@nixpkgs.nixlore.dev>
References: <216883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216883#issuecomment-1435764256
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I can confirm this works for fixing this issue: [ValveSoftware/Proton#3189 (comment)](https://github.com/ValveSoftware/Proton/issues/3189#issuecomment-1434166897)
> 
> I doubt that's possible. How did you test this patch and in what soldier Version?

By making the same changes as an overlay.  I'm not sure how to check the soldier version; but it was with Proton 6.3-8, and steam runtime version 20221019.0.
