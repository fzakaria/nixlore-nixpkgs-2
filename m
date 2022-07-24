From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] railway: init at 1.8.3
Date: Sun, 24 Jul 2022 02:14:58 +0000
Message-ID: <182603.r1048583335@nixpkgs.nixlore.dev>
In-Reply-To: <182603@nixpkgs.nixlore.dev>
References: <182603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182603#pullrequestreview-1048583335
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you test with `ldflags = [ "-s" "-w" ]`, and if it builds and runs fine, push that? LGTM otherwise.
