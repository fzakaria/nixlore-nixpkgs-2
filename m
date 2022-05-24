From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: Enable crash reporter by default.
Date: Tue, 24 May 2022 15:58:41 +0000
Message-ID: <171900.c1136110181@nixpkgs.nixlore.dev>
In-Reply-To: <171900@nixpkgs.nixlore.dev>
References: <171900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171900#issuecomment-1136110181
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, that's Thunderbird 78.10.2, which isn't even supported upstream anymore. I'm not even sure what version of NixOS you're running. Debug symbols are only available for builds that appear on `nixos-unstable`, `nixpkgs-unstable` currently. Will be available for 22.05 channels soon, never for 21.11.
