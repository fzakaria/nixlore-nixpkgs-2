From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tart: init at 1.6.0
Date: Fri, 16 Jun 2023 06:23:53 +0000
Message-ID: <237895.c1594170609@nixpkgs.nixlore.dev>
In-Reply-To: <237895@nixpkgs.nixlore.dev>
References: <237895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237895#issuecomment-1594170609
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added softnet as an optional dependency. It's from a release binary for now but I will keep an eye out for the Darwin SDK bump (https://github.com/NixOS/nixpkgs/pull/229210) and rewrite it as a source-build afterwards.
