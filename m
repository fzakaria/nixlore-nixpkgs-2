From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: session support can be disabled if needed
Date: Tue, 11 Apr 2023 17:06:47 +0000
Message-ID: <225709.c1503788169@nixpkgs.nixlore.dev>
In-Reply-To: <225709@nixpkgs.nixlore.dev>
References: <225709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225709#issuecomment-1503788169
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, we can do that for sure. I was introducing the flag since there were already some other existing flags.

IMHO, in the best world we should have all the `configureFlags` available as attributes, don't you think?
