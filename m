From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc48: remove
Date: Thu, 21 Sep 2023 01:38:34 +0000
Message-ID: <256328.r1636741827@nixpkgs.nixlore.dev>
In-Reply-To: <256328@nixpkgs.nixlore.dev>
References: <256328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256328#pullrequestreview-1636741827
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It should be replaced with an error when evaluated at the very least. Even better would be a `lib.warn` first for a release.
