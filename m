From: "meatballhat" <meatballhat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: use fetchFromGitHub, fix shellcheck hints
Date: Fri, 15 Sep 2023 03:43:54 +0000
Message-ID: <238836.c1720441334@nixpkgs.nixlore.dev>
In-Reply-To: <238836@nixpkgs.nixlore.dev>
References: <238836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238836#issuecomment-1720441334
X-GitHub-Login: meatballhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 If you happen to see this ❤️ Switching to assuming a source repo on github means that we can't use the update script with our [fork of glitch-soc on gitlab](https://gitlab.com/tootcat/glitch) What do you think about moving back to using `--url` (or supporting both 😬)? A very understandable answer would be "don't use this update script" 🙇🏼
