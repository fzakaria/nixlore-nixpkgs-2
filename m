From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AppStream data missing from Firefox packages
Date: Thu, 05 Jan 2023 17:14:46 +0000
Message-ID: <209116.c1372498208@nixpkgs.nixlore.dev>
In-Reply-To: <209116@nixpkgs.nixlore.dev>
References: <209116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209116#issuecomment-1372498208
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> that it can be picked up by AppStream-consuming tools (such as 'software center' implementations).

But you cannot install anything with Discover on NixOS anyway. Are there tools that consume this data? If not I wouldn't bother.

---

Got the answer on matrix: Programs like https://github.com/vlinkz/nix-software-center use it.
