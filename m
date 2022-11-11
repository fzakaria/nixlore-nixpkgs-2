From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] obs-studio: 28.0.3 -> 28.1.2, plugins fixes
Date: Fri, 11 Nov 2022 14:08:56 +0000
Message-ID: <200639.c1311738150@nixpkgs.nixlore.dev>
In-Reply-To: <200639@nixpkgs.nixlore.dev>
References: <200639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200639#issuecomment-1311738150
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also still missing: 22.11 release notes for the major version bump and plugin breakage, as [previously noted by raphaelr](https://github.com/NixOS/nixpkgs/pull/194578#issuecomment-1272291769).

I disagree, we are bumping packages all the time without mentioning it in the changelog. The commonly used plugins are working. obs-hyperion is probably not used by anyone and thus marked as broken. No need for release notes IMHO.
