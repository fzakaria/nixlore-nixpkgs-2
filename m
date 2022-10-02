From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 2.2.6 -> 2.2.9
Date: Sun, 02 Oct 2022 21:18:37 +0000
Message-ID: <193991.c1264735315@nixpkgs.nixlore.dev>
In-Reply-To: <193991@nixpkgs.nixlore.dev>
References: <193991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193991#issuecomment-1264735315
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does look like a Quicklisp bump might be needed due to `sb-unix:unix-select` being dropped…
