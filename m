From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: merge `env` in body of derivation
Date: Thu, 31 Aug 2023 18:12:06 +0000
Message-ID: <252611.r1605396605@nixpkgs.nixlore.dev>
In-Reply-To: <252611@nixpkgs.nixlore.dev>
References: <252611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252611#pullrequestreview-1605396605
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM.

I'm wondering why env was inside the optionalAttrs rather than the other way around anyhow.

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
