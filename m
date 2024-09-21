From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enforce that package argument defaults are applied, cleans up optional dependency convention
Date: Sat, 21 Sep 2024 16:46:47 +0000
Message-ID: <131271.c2365249681@nixpkgs.nixlore.dev>
In-Reply-To: <131271@nixpkgs.nixlore.dev>
References: <131271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131271#issuecomment-2365249681
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I measured it again, and it turns out to be about an 1.8% increase in evaluation time for `nix-env -qa --file .` for a sample size of 15 (takes about 2 minutes each). Here's a graph:

Could you provide how did you generate that graph?
