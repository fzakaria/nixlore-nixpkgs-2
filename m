From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mpfi
Date: Wed, 13 Sep 2023 13:20:12 +0000
Message-ID: <254809.c1717624159@nixpkgs.nixlore.dev>
In-Reply-To: <254809@nixpkgs.nixlore.dev>
References: <254809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254809#issuecomment-1717624159
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your PR looks cleaner to me. I'd just prefer if it wouldn't silently fetch the same commit in case the package is updated to a new version some day.
