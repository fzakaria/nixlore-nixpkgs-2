From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: conservative undefined variables
Date: Mon, 26 Jul 2021 08:45:39 +0000
Message-ID: <130607.r714592517@nixpkgs.nixlore.dev>
In-Reply-To: <130607@nixpkgs.nixlore.dev>
References: <130607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130607#pullrequestreview-714592517
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This one seems quite safe, though anyway, I expect we'll batch multiple of these stdenv PRs into one Hydra jobset that "verifies the impact".

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
