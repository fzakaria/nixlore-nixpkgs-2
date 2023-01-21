From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove empty go vendor hashes
Date: Sat, 21 Jan 2023 22:36:08 +0000
Message-ID: <211962.c1399346013@nixpkgs.nixlore.dev>
In-Reply-To: <211962@nixpkgs.nixlore.dev>
References: <211962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211962#issuecomment-1399346013
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should warn at the eval level instead of throwing a hard error
