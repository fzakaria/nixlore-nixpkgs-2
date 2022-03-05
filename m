From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No longer able to download Nvidia Video Codec SDK
Date: Sat, 05 Mar 2022 03:20:04 +0000
Message-ID: <150830.c1059671826@nixpkgs.nixlore.dev>
In-Reply-To: <150830@nixpkgs.nixlore.dev>
References: <150830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150830#issuecomment-1059671826
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is no longer tenable - The file in question, `video-sdk-601.zip` is no longer available from any sources I can find, be it nvidia themselves (link rot) or websites like Archive.org, which means that nvenc encoding on NixOS is no longer possible, at least using this package.
