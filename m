From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify: use `hash` instead of `sha512` in update script
Date: Wed, 04 Oct 2023 18:13:35 +0000
Message-ID: <258780.c1747405963@nixpkgs.nixlore.dev>
In-Reply-To: <258780@nixpkgs.nixlore.dev>
References: <258780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258780#issuecomment-1747405963
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With a commit named `spotify: fix update script` I assume the script doesn't work as-is. But it does. I think this is better: `spotify: use hash instead of sha512 in update script`.
