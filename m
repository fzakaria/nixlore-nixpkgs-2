From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sane-backend: deprecate phases
Date: Wed, 23 Feb 2022 16:54:43 +0000
Message-ID: <161548.r891382096@nixpkgs.nixlore.dev>
In-Reply-To: <161548@nixpkgs.nixlore.dev>
References: <161548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161548#pullrequestreview-891382096
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This code is somewhat unidiomatic. I think it would be much easier to just drop the assignment of phases.
