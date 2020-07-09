From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nss: 3.52.1 -> 3.54
Date: Thu, 09 Jul 2020 14:50:42 +0000
Message-ID: <91746.c656174257@nixpkgs.nixlore.dev>
In-Reply-To: <91746@nixpkgs.nixlore.dev>
References: <91746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91746#issuecomment-656174257
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I asked upstream and they said the "intended" version for ESR 68 is 3.44.4. They also opened this issue https://bugzilla.mozilla.org/show_bug.cgi?id=1651505

I don't feel like I'm in the position to make a decision on if we should have two versions of NSS, drop ESR 68 or whatever else to do, so I'll probably have to leave this as is, for now.
