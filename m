From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] emacs: adapt substituteInPlace invocation to sync with upstream
Date: Mon, 17 Oct 2022 13:09:59 +0000
Message-ID: <193621.r1144130758@nixpkgs.nixlore.dev>
In-Reply-To: <193621@nixpkgs.nixlore.dev>
References: <193621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193621#pullrequestreview-1144130758
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Since this has silently failed once already, could we make this a patch instead? That will blow up the derivation right from the start when the patch doesn't apply anymore.
