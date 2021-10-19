From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] picom-next: init at vNext
Date: Tue, 19 Oct 2021 15:14:59 +0000
Message-ID: <142171.c946827830@nixpkgs.nixlore.dev>
In-Reply-To: <142171@nixpkgs.nixlore.dev>
References: <142171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142171#issuecomment-946827830
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fork doesn't seem to have any commits that are not already available on upstream's `next` branch: 
![2021-10-19_12-12-29-screenshot](https://user-images.githubusercontent.com/844343/137939650-7d7ef38f-2ba4-4955-8073-147af62fc67d.png)

If the idea is to have a another package just to get this feature, wouldn't it be better to have a `picom-next` package using upstream's `next` branch as source instead? I really don't see much value in packaging this fork as-is.
