From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages_8_{5,6}: drop
Date: Thu, 23 Mar 2023 11:20:48 +0000
Message-ID: <222692.c1481012610@nixpkgs.nixlore.dev>
In-Reply-To: <222692@nixpkgs.nixlore.dev>
References: <222692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222692#issuecomment-1481012610
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. Otherwise, the PR could be more aggressive, as keeping all versions of Coq from 8.7 to 8.17 still seems like a huge maintenance burden.

EDIT: Also, the only packages depending on OCaml 4.09 are still Coq.
