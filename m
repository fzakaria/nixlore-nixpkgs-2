From: "alesya-h" <alesya-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nxpmicro-mfgtools: add udev rules
Date: Sun, 21 Feb 2021 03:01:19 +0000
Message-ID: <113682.c782787050@nixpkgs.nixlore.dev>
In-Reply-To: <113682@nixpkgs.nixlore.dev>
References: <113682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113682#issuecomment-782787050
X-GitHub-Login: alesya-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bmilanov in https://github.com/NXPmicro/mfgtools/commit/cc63277048de4956c436cdf32d53011f813dce9b (a month ago) they changed 99-uuu.rules to 70-uuu.rules. I wrote it that way to accomodate this change in the future version release.
