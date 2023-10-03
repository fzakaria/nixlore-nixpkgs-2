From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.linuxBuilder: Allow specifying different guest architectures
Date: Tue, 03 Oct 2023 14:40:36 +0000
Message-ID: <258502.r1655399179@nixpkgs.nixlore.dev>
In-Reply-To: <258502@nixpkgs.nixlore.dev>
References: <258502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258502#pullrequestreview-1655399179
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This adds unnecessary glue code, is untested and undocumented.
Is it even a good idea to run a different guest architecture, or isn't that horribly slow?
