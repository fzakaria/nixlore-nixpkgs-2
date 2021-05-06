From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oathToolkit: 2.6.6 -> 2.6.7
Date: Thu, 06 May 2021 01:38:28 +0000
Message-ID: <121491.c833161864@nixpkgs.nixlore.dev>
In-Reply-To: <121491@nixpkgs.nixlore.dev>
References: <121491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121491#issuecomment-833161864
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would rather not. The tarballs from GitLab do not contain a configure script, so the build gets more complicated. (see 483200692b134c3e8ec0a25d38dd3759f7e4f092 or what was removed in cf9bf19bf32f8866b19fca02705e02be204a601d)
