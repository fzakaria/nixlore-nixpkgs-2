From: "cleeyv" <cleeyv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jitsi: update
Date: Wed, 03 Aug 2022 18:53:22 +0000
Message-ID: <185033.c1204352183@nixpkgs.nixlore.dev>
In-Reply-To: <185033@nixpkgs.nixlore.dev>
References: <185033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185033#issuecomment-1204352183
X-GitHub-Login: cleeyv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just did a test deployment from "github:sbruder/nixpkgs/update-jitsi-meet" and it ran a conference with 4 participants with no problems.

I also ran the old and new update script commands and reproduced the bug with the old one and the fix in the new one. Good job catching this, @sbruder!
