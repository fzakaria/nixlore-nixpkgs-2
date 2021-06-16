From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mautrix-telegram: 0.9.0 -> 0.10.0
Date: Wed, 16 Jun 2021 09:19:18 +0000
Message-ID: <126872.c862197968@nixpkgs.nixlore.dev>
In-Reply-To: <126872@nixpkgs.nixlore.dev>
References: <126872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126872#issuecomment-862197968
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I neither use signal nor mautrix-signal, so I don't have a reasonable way to test it. But is there anything wrong with adding `mautrix_0_8` & `mautrix_0_9` here for now and remove `_0_8` when the new mautrix-signal is out? These are applications that are incompatible with the other version, so a mix-up seems rather unlikely to me or am I missing some other issue with this approach?
