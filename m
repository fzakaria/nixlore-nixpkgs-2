From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.markdownify: init at 0.10.1
Date: Tue, 07 Dec 2021 22:52:06 +0000
Message-ID: <149376.c988319001@nixpkgs.nixlore.dev>
In-Reply-To: <149376@nixpkgs.nixlore.dev>
References: <149376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149376#issuecomment-988319001
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When upstreaming bugs, I would try to confine the language to the domain. What I mean by this is that nixos is not really relevant to the fact that there's a newer version of flake, and that new version is still compatible with the tests.
