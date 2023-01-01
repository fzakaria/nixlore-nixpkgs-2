From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfinmediaplayer segfaults
Date: Sun, 01 Jan 2023 15:37:24 +0000
Message-ID: <205141.c1368470584@nixpkgs.nixlore.dev>
In-Reply-To: <205141@nixpkgs.nixlore.dev>
References: <205141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205141#issuecomment-1368470584
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected to b97cda7d44aa78fe915df7b0c18e3d6ed9edd157 being the first bad commit.
