From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] cairo: 1.16.0 -> 1.18.0
Date: Mon, 09 Oct 2023 07:49:43 +0000
Message-ID: <257301.c1752500245@nixpkgs.nixlore.dev>
In-Reply-To: <257301@nixpkgs.nixlore.dev>
References: <257301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257301#issuecomment-1752500245
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jobset created: https://hydra.nixos.org/jobset/nixpkgs/pr-257301-cairo-1.18

I doubt that it will be possible to get significant amounts of builds for this PR done this week, with all-rebuilding rush starting on Wednesday due to security fixes.  I guess we'll also wait with gnome jobset until this progresses?  (it also contains the update and it doesn't make much sense to me for these jobsets to compete against each other for builders)
