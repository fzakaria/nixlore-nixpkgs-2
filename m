From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-erlang-mk: add support for buildFlags, preserve buildInputs
Date: Tue, 15 Sep 2020 20:51:23 +0000
Message-ID: <97984.c692972154@nixpkgs.nixlore.dev>
In-Reply-To: <97984@nixpkgs.nixlore.dev>
References: <97984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97984#issuecomment-692972154
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The second commit makes `buildErlangMk` preserve the passed-in `buildInputs`.
