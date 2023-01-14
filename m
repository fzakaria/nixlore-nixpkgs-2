From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asterisk: 16.29.0 -> 16.30.0, 18.15.0 -> 18.16.0, 19.7.0 -> 19.8.0, 20.0.0 -> 20.1.0
Date: Sat, 14 Jan 2023 14:34:55 +0000
Message-ID: <210690.c1382755126@nixpkgs.nixlore.dev>
In-Reply-To: <210690@nixpkgs.nixlore.dev>
References: <210690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210690#issuecomment-1382755126
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patches for CVE-2022-31031 and CVE-2022-39244 seems to be already applied but I should have kept the one for CVE-2022-39269.

Good catch for CVE-2022-23537 and CVE-2022-23547. I will re-use the patches you made in #210128. I'm moving back the PR to draft until I can get back to it later today.
