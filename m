From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] kdeApplications: Use latest qt515 by default
Date: Fri, 23 Oct 2020 15:28:48 +0000
Message-ID: <101369.r515778861@nixpkgs.nixlore.dev>
In-Reply-To: <101369@nixpkgs.nixlore.dev>
References: <101369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101369#pullrequestreview-515778861
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think the bot requested my review due to changes to `drumstick`, which look fine to me. I'm not qualified to comment on the overall changes, but cleaning up Qt version mismatches seems like something we should do.

I'm curious, would this PR fix the problems I was investigating over at https://github.com/NixOS/nixpkgs/issues/98268#issuecomment-706855440?

Reviewed-by: solson <solson@users.noreply.github.com>
