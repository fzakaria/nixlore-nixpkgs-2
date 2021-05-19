From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moc: always use newest ffmpeg
Date: Wed, 19 May 2021 05:27:19 +0000
Message-ID: <123486.c843757015@nixpkgs.nixlore.dev>
In-Reply-To: <123486@nixpkgs.nixlore.dev>
References: <123486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123486#issuecomment-843757015
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of pinning it to `ffmpeg_4`, shouldn't we take this opportunity and make it `ffmpeg` so we (possibly) don't have to touch it again?
