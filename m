From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnupg: (fix) use runtimeShell to call updatestartuptty
Date: Tue, 03 Jan 2023 14:38:10 +0000
Message-ID: <207887.r1234645667@nixpkgs.nixlore.dev>
In-Reply-To: <207887@nixpkgs.nixlore.dev>
References: <207887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207887#pullrequestreview-1234645667
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested this with a couple of shells and it seems to be working as expected.
Can you just fix the newline at the end?

Reviewed-by: rnhmjoj <rnhmjoj@users.noreply.github.com>
