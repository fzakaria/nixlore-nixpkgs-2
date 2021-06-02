From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-testing: update to latest 5.13-rc6
Date: Wed, 02 Jun 2021 14:42:25 +0000
Message-ID: <125082.c853087707@nixpkgs.nixlore.dev>
In-Reply-To: <125082@nixpkgs.nixlore.dev>
References: <125082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125082#issuecomment-853087707
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure, but maybe the changes to `common-config` should be a separate commit (because its not just about the `rc` kernel). Also might benefit from some explanation / or reference to the upstream changes that make them necessary.
