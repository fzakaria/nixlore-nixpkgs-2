From: "sestrella" <sestrella@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.neon: init at 2021-07-30
Date: Mon, 30 Aug 2021 16:02:57 +0000
Message-ID: <136130.c908466842@nixpkgs.nixlore.dev>
In-Reply-To: <136130@nixpkgs.nixlore.dev>
References: <136130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136130#issuecomment-908466842
X-GitHub-Login: sestrella
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moving forward, It would be nice to let the script figure out the default branch by calling `GET /repos/{owner}/{repo}` first using the information provided by `--add "{owner}/{repo}"`, I'm going to open an issue in order to star a discussion.

https://docs.github.com/en/rest/reference/repos#get-a-repository--code-samples
