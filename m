From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedrivegui: init at 1.0.3
Date: Mon, 23 Oct 2023 14:39:15 +0000
Message-ID: <259224.c1775356404@nixpkgs.nixlore.dev>
In-Reply-To: <259224@nixpkgs.nixlore.dev>
References: <259224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259224#issuecomment-1775356404
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, there is no mention of minimum python version that I could find. I don’t know what a sensible default would be so I just went with 3.0. Happy to set to something else.
> In that case let’s just drop it - we are building it only with py3 anyway. There’s been a lot of churn on this PR - thank you for your work and patience!

I've returned the `sed` command and dropped the python minimum version in the latest commit. Apologies for any excess churn caused at my end! Many thanks for all the input from you and everyone else. Much appreciated!
