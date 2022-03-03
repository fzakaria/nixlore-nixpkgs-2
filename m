From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thermald: disable -Werror
Date: Thu, 03 Mar 2022 14:44:17 +0000
Message-ID: <162568.c1058112804@nixpkgs.nixlore.dev>
In-Reply-To: <162568@nixpkgs.nixlore.dev>
References: <162568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162568#issuecomment-1058112804
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ymatsiuk  I'm pulling your branch as an overlay and then I try to rebuild my system. I didn't pay attention and called it with `super.python3Packages.callPackage`. Sorry my mistake.
