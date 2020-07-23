From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodejs: 10.21.0 -> 10.22.0, 12.18.2 -> 12.18.3, 14.5.0 -> 14.6.0
Date: Thu, 23 Jul 2020 06:30:39 +0000
Message-ID: <93618.c662840785@nixpkgs.nixlore.dev>
In-Reply-To: <93618@nixpkgs.nixlore.dev>
References: <93618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93618#issuecomment-662840785
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This conflicts with https://github.com/NixOS/nixpkgs/pull/93482 when merging staging-next into staging. **Edit:** Never mind, the default is `icu67` so we can just use https://github.com/NixOS/nixpkgs/pull/93482. Resolved in cf64230d42ba59982643d8e8fe284a2093b2be3c.
