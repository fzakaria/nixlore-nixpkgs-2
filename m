From: "n3oney" <n3oney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/lemmy: misc improvements
Date: Thu, 15 Jun 2023 17:00:12 +0000
Message-ID: <236295.c1593429987@nixpkgs.nixlore.dev>
In-Reply-To: <236295@nixpkgs.nixlore.dev>
References: <236295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236295#issuecomment-1593429987
X-GitHub-Login: n3oney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> that would be likely to break someone's setup.

Thing is, the setup currently does not work without specifying the uri anyways, and changing this would only set the uri when someone hasn’t manually set it, so I don’t see a way of it breaking honestly.
