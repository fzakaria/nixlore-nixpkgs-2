From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: explicitly enable RAS
Date: Thu, 26 Nov 2020 09:13:54 +0000
Message-ID: <104760.c734174367@nixpkgs.nixlore.dev>
In-Reply-To: <104760@nixpkgs.nixlore.dev>
References: <104760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104760#issuecomment-734174367
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann I'm leaving EDAC et al. out of this so at least `RAS = yes;` can be merged. EDAC and whatnot can always be done separately if it turns out to be needed.
