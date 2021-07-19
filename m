From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localtime: Failed to start GeoClue2 Client
Date: Mon, 19 Jul 2021 13:09:32 +0000
Message-ID: <130555.c882533650@nixpkgs.nixlore.dev>
In-Reply-To: <130555@nixpkgs.nixlore.dev>
References: <130555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130555#issuecomment-882533650
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've known of this for a few months now, and believe it was caused by https://github.com/NixOS/nixpkgs/pull/117439. I didn't have time to figure out what was going on exactly at that point, but a similar solution to https://github.com/NixOS/nixpkgs/pull/129630 might be possible?
