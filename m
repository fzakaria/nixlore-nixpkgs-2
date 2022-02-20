From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-21.11] libxslt: Fix use-after-free in xsltApplyTemplates
Date: Sun, 20 Feb 2022 17:20:48 +0000
Message-ID: <160895.c1046283615@nixpkgs.nixlore.dev>
In-Reply-To: <160895@nixpkgs.nixlore.dev>
References: <160895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160895#issuecomment-1046283615
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah. 21.11 doesn't like the `hash` attribute.
