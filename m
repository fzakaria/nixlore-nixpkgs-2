From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fetch sage patches from github instead of now-defunct trac
Date: Sat, 02 Sep 2023 17:05:55 +0000
Message-ID: <252962.c1703889899@nixpkgs.nixlore.dev>
In-Reply-To: <252962@nixpkgs.nixlore.dev>
References: <252962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252962#issuecomment-1703889899
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(we don't auto-strip `?…` from file names in fetches, which is why there are rebuilds)
