From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passage: fix getopt path on darwin
Date: Tue, 04 Jul 2023 10:31:30 +0000
Message-ID: <241457.c1619987674@nixpkgs.nixlore.dev>
In-Reply-To: <241457@nixpkgs.nixlore.dev>
References: <241457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241457#issuecomment-1619987674
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, replacing `GETOPT` by `getopt` should work.
