From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [backport 210848] tagparser: 11.5.0 -> 11.5.1
Date: Mon, 16 Jan 2023 08:57:59 +0000
Message-ID: <210849.c1383690005@nixpkgs.nixlore.dev>
In-Reply-To: <210849@nixpkgs.nixlore.dev>
References: <210849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210849#issuecomment-1383690005
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might accidentally break the ref yourself, if you need to fixup anything for whatever reason before merging. IMHO it's a foot gun.
