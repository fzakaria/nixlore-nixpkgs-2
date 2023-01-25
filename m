From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] netbox: 3.3.9 -> 3.4.7, netbox_3_3: init at 3.3.10, RFC42-style options, more tests
Date: Wed, 25 Jan 2023 16:29:56 +0000
Message-ID: <206983.r1269692958@nixpkgs.nixlore.dev>
In-Reply-To: <206983@nixpkgs.nixlore.dev>
References: <206983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206983#pullrequestreview-1269692958
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Well, all of this is very high quality. :)
My only worries are the following:

- should not we introduce a state version mechanism?
- should we introduce a flag to disable automatic migrations? (to prevent any dataloss)

Reviewed-by: RaitoBezarius <RaitoBezarius@users.noreply.github.com>
