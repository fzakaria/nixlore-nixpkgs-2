From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] dovecot: add patches for CVE-2021-29157 & CVE-2021-33515
Date: Sun, 27 Jun 2021 13:32:14 +0000
Message-ID: <127943.r693417673@nixpkgs.nixlore.dev>
In-Reply-To: <127943@nixpkgs.nixlore.dev>
References: <127943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127943#pullrequestreview-693417673
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Whew, what a mess. I quickly skimmed the upstream commits vs your cobbled together patch and ran the dovecot NixOS. More due diligence would be very expensive, so let's stop here and go for a merge. I don't expect any breakage honestly.

Reviewed-by: mweinelt <mweinelt@users.noreply.github.com>
