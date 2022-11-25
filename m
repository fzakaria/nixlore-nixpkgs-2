From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crun: 1.7 -> 1.7.1
Date: Fri, 25 Nov 2022 21:44:01 +0000
Message-ID: <202913.r1194779407@nixpkgs.nixlore.dev>
In-Reply-To: <202913@nixpkgs.nixlore.dev>
References: <202913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202913#pullrequestreview-1194779407
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> criu: load libcriu dynamically.

we might need to do something about this, libcriu no longer shows up in the `ldd` output
