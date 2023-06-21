From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-lint: remove top-level attribute
Date: Wed, 21 Jun 2023 17:15:17 +0000
Message-ID: <236766.r1491305677@nixpkgs.nixlore.dev>
In-Reply-To: <236766@nixpkgs.nixlore.dev>
References: <236766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236766#pullrequestreview-1491305677
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Yes this might be fine, but the toplevel attributes are part of Nixpkgs API, so we shouldn't break this without deprecating it
