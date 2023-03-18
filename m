From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: add option to delay renewal untill after other units
Date: Sat, 18 Mar 2023 15:57:02 +0000
Message-ID: <221363.r1347026529@nixpkgs.nixlore.dev>
In-Reply-To: <221363@nixpkgs.nixlore.dev>
References: <221363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221363#pullrequestreview-1347026529
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks good, however what do you think of adding the time sync dependency by default? Seems like it would be a common enough concern

Reviewed-by: m1cr0man <m1cr0man@users.noreply.github.com>
