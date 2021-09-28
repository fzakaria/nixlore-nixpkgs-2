From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: use libiconv on Darwin
Date: Tue, 28 Sep 2021 18:32:22 +0000
Message-ID: <137870.r765822089@nixpkgs.nixlore.dev>
In-Reply-To: <137870@nixpkgs.nixlore.dev>
References: <137870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137870#pullrequestreview-765822089
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This works for me now, macos 10.15 (and manages to build `beautifulsoup4`). Still wish we could figure out why it's not being picked up as it should.

Reviewed-by: risicle <risicle@users.noreply.github.com>
