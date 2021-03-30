From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jq: add configuration option to disable regex support
Date: Tue, 30 Mar 2021 02:45:03 +0000
Message-ID: <117895.c809862927@nixpkgs.nixlore.dev>
In-Reply-To: <117895@nixpkgs.nixlore.dev>
References: <117895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117895#issuecomment-809862927
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know. The only real difference I noticed it's that nixfmt enforces short lines for very long strings which usually ends up with a strange line break after the variable followed by a 140 character URL which does not improve anything.

Sure, it's not perfect but a consistent style that people don't have to talk about/waste time on is much preferred to the current situation.
