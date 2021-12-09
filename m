From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/gnupg-ccid: init udev rules
Date: Thu, 09 Dec 2021 17:36:33 +0000
Message-ID: <121085.r827998391@nixpkgs.nixlore.dev>
In-Reply-To: <121085@nixpkgs.nixlore.dev>
References: <121085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121085#pullrequestreview-827998391
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested OK on Yubikey 5 with gnupg 2.3.3 from #145434

(Did not work with "076b:3031 OmniKey AG OMNIKEY 3x21 Smart Card Reader" even adding a rule for it)
