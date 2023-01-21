From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiftool: 12.54 -> 12.55
Date: Sat, 21 Jan 2023 07:48:10 +0000
Message-ID: <211821.c1399201515@nixpkgs.nixlore.dev>
In-Reply-To: <211821@nixpkgs.nixlore.dev>
References: <211821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211821#issuecomment-1399201515
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

photoprism already fails to build on master (transitively, via dependency `gmic`), so it's not a regression.
