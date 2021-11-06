From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.slackclient: disable tests on darwin
Date: Sat, 06 Nov 2021 18:36:01 +0000
Message-ID: <144840.c962492505@nixpkgs.nixlore.dev>
In-Reply-To: <144840@nixpkgs.nixlore.dev>
References: <144840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144840#issuecomment-962492505
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

does this need `__darwinAllowLocalNetworking = true;`?
