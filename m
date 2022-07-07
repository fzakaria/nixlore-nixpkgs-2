From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Shell updates
Date: Thu, 07 Jul 2022 06:34:09 +0000
Message-ID: <180418.c1177149959@nixpkgs.nixlore.dev>
In-Reply-To: <180418@nixpkgs.nixlore.dev>
References: <180418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180418#issuecomment-1177149959
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I miss the reason to change this from a recursive set to the function used. It doesn't look as nice and I cannot see why it's needed specifically. Also I don't think it's a very common pattern.

Please amend the commit message with a reasoning or revert the change back to using a recursive set.
