From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterbird: 102.8.0-bb30 -> 102.12.0-bb37
Date: Tue, 04 Jul 2023 22:23:09 +0000
Message-ID: <241560.c1620795028@nixpkgs.nixlore.dev>
In-Reply-To: <241560@nixpkgs.nixlore.dev>
References: <241560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241560#issuecomment-1620795028
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you feel able to commit to trying to keep the version in all supported branches up to date with security fixes (at least those releases based on versions mentioned in the upstream [security advisories list](https://www.mozilla.org/en-US/security/known-vulnerabilities/thunderbird/)) going forward, or else set `knownVulnerabilities` in the relevant branches (including unstable if applicable)?
