From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: init at 0.17.0
Date: Tue, 03 Oct 2023 12:47:28 +0000
Message-ID: <258341.r1655113081@nixpkgs.nixlore.dev>
In-Reply-To: <258341@nixpkgs.nixlore.dev>
References: <258341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258341#pullrequestreview-1655113081
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Otherwise LGTM

Tested and it's working. Only thing that I found out is that the graphql support is incomplete so far, like, can't fetch the schema to generate documentation but it seems like a upstream issue.
