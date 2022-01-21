From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CockroachDB: 20.1.8 -> {20.2.18, 21.1.13, 21.2.4}
Date: Fri, 21 Jan 2022 15:49:03 +0000
Message-ID: <152626.c1018629466@nixpkgs.nixlore.dev>
In-Reply-To: <152626@nixpkgs.nixlore.dev>
References: <152626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152626#issuecomment-1018629466
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I do not have a mac to test this with.

>It builds until yarn tries to download some files that are missing in the pkg/ui/yarn-vendor directory. Probably there may be a workaround, but better to solve the issue upstream.
>
> Also found this one: cockroachdb/cockroach#75137

Any idea on a time frame to have this fixed upstream @rail?
