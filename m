From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackass: init at v0.2.3
Date: Wed, 23 Aug 2023 07:45:47 +0000
Message-ID: <241989.c1689454954@nixpkgs.nixlore.dev>
In-Reply-To: <241989@nixpkgs.nixlore.dev>
References: <241989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241989#issuecomment-1689454954
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything with the vst2 sdk is made incorrectly right now, and I think conforming with the precedent would be fine for one last package. After that, we make a PR to make them all correct. That way we have one PR for each of the changes and we're not adding two packages in this one PR.
