From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Glaxnimate: init at 0.5.1
Date: Sun, 08 Jan 2023 11:45:45 +0000
Message-ID: <209669.c1374815162@nixpkgs.nixlore.dev>
In-Reply-To: <209669@nixpkgs.nixlore.dev>
References: <209669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209669#issuecomment-1374815162
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can build it and create a basic animation.

## Working

* Creating a basic animation
* SVG export
* Lottie export
* MP4 export

## Failing

* GIF export: `"2023-01-08T12:42:47" "Error" "Animated Raster" "" "Plugin raised an exception"`

I'd be fine with accepting this (as soon as whitespace issues are fixed) and opening the failing GIF export as a separate issue.
