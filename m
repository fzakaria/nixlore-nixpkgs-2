From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.83.1 -> 7.84.0
Date: Mon, 27 Jun 2022 20:36:03 +0000
Message-ID: <179314.c1167861150@nixpkgs.nixlore.dev>
In-Reply-To: <179314@nixpkgs.nixlore.dev>
References: <179314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179314#issuecomment-1167861150
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happens because in #167342 lzma (an alias for xz) was added. I'll fix this in a minute.
