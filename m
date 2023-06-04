From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 85: cereal-1.3.0: 2 advisories [9.8]
Date: Sun, 04 Jun 2023 07:27:40 +0000
Message-ID: <90735.c1575443399@nixpkgs.nixlore.dev>
In-Reply-To: <90735@nixpkgs.nixlore.dev>
References: <90735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90735#issuecomment-1575443399
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CVE-2020-11105 was fixed in 4509181d6c3eeafd6c4f032926f0a6d01a011f93.
CVE-2020-11104 remains unfixed, see https://github.com/USCiLab/cereal/issues/625.

Should be marked knownVulnerable. PTAL @Moredread
