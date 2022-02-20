From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] desktopToDarwinBundle: fix squircle icons
Date: Sun, 20 Feb 2022 07:43:57 +0000
Message-ID: <161003.r887999426@nixpkgs.nixlore.dev>
In-Reply-To: <161003@nixpkgs.nixlore.dev>
References: <161003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161003#pullrequestreview-887999426
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the shout out!  Unfortunately, I don't think this approach is going to work (see comment).  Although, I don't fully understand why using a `.icns` file in your case produces a different corner shape?  Is that a setting of the `.icns` file or something that can be set in the plist?
