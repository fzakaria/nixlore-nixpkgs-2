From: "andre-krueger" <andre-krueger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neo layout - 4th layer arrow keys not working in JetBrains IDEs
Date: Wed, 24 Mar 2021 10:07:49 +0000
Message-ID: <114299.c805669580@nixpkgs.nixlore.dev>
In-Reply-To: <114299@nixpkgs.nixlore.dev>
References: <114299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114299#issuecomment-805669580
X-GitHub-Login: andre-krueger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is unfortunately still an issue with the IDEs installed from this commit: ac1d24c91176805a561116fbc5be249e96180717

I also don't see a reason why 2021.1 should fix this, because as far as I understood it, besides other updates/fixes in that release, they only enable `Use national layouts for shortcuts` as a default. But even with that option, the arrow keys don't work.
