From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openjdk15: broken build
Date: Sat, 27 Feb 2021 09:47:03 +0000
Message-ID: <114495.c787045386@nixpkgs.nixlore.dev>
In-Reply-To: <114495@nixpkgs.nixlore.dev>
References: <114495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114495#issuecomment-787045386
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@collares you are correct, that commit introduced the issue. I've opened a PR to revert it pending a proper fix.
