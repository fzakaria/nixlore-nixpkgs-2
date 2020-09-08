From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lyrebird: init at 1.1.0
Date: Tue, 08 Sep 2020 19:48:58 +0000
Message-ID: <96895.c689099463@nixpkgs.nixlore.dev>
In-Reply-To: <96895@nixpkgs.nixlore.dev>
References: <96895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96895#issuecomment-689099463
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those are normal, you'll need to put "Toggle Lyrebird" into the on position, then play around with the presets / pitch shift value while having something listening to the newly created "Lyrebird Virtual Input" device.

Tested with Discord, device gets picked up and successfully applies the selected presets.
