From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustc: 1.43.0 -> 1.44.1
Date: Tue, 30 Jun 2020 18:36:19 +0000
Message-ID: <89576.c651971135@nixpkgs.nixlore.dev>
In-Reply-To: <89576@nixpkgs.nixlore.dev>
References: <89576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89576#issuecomment-651971135
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should be updated to 1.44.1 IMO. Apparently 1.44.0 had several
> regressions:
> https://github.com/rust-lang/rust/blob/stable/RELEASES.md#version-1441-2020-06-18

Done.

Thunderbird and Firefox are now broken due to #85189, but I think it's
reasonable to assume that if they built with 1.44.0 they'll build with
1.44.1.
