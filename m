From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMozillaMach: Apply musl compat patch up to 114.0
Date: Fri, 28 Apr 2023 17:00:53 +0000
Message-ID: <228739.c1527837051@nixpkgs.nixlore.dev>
In-Reply-To: <228739@nixpkgs.nixlore.dev>
References: <228739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228739#issuecomment-1527837051
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The condition is wrong?  This rebuilds `firefox` which shouldn't happen.  (just a quick glance for now)
