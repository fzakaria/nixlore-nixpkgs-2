From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfy.sh: remove default attachment-cache-dir
Date: Fri, 30 Jun 2023 08:46:07 +0000
Message-ID: <240160.c1614335894@nixpkgs.nixlore.dev>
In-Reply-To: <240160@nixpkgs.nixlore.dev>
References: <240160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240160#issuecomment-1614335894
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, I instead made base-url a required option.

IMHO the other settings whose default is provided
should be done so as well so that they show up
in the documentation.  Since some explaination
behind the defaults is needed and you should know them
better than me, having setting them up, I'll leave it to you.
