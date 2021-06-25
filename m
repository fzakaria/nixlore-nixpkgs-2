From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] plasma5: 5.21.5 -> 5.22
Date: Fri, 25 Jun 2021 19:27:09 +0000
Message-ID: <127389.r693132501@nixpkgs.nixlore.dev>
In-Reply-To: <127389@nixpkgs.nixlore.dev>
References: <127389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127389#pullrequestreview-693132501
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've been testing it for a couple of days now, and everything has been working great so far. Even wayland with nvidia reverse prime works out-of-the-box! It'd be good if `ksysguard` is provided as a package outside of the main plasma5 group. I'm no maintainer, so approving only to provide my experience with the patchset.

Reviewed-by: andrevmatos <andrevmatos@users.noreply.github.com>
