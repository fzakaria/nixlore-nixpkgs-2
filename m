From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-manager: 2023-04-02 -> 2023-05-30
Date: Fri, 04 Aug 2023 16:01:18 +0000
Message-ID: <235114.c1665849636@nixpkgs.nixlore.dev>
In-Reply-To: <235114@nixpkgs.nixlore.dev>
References: <235114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235114#issuecomment-1665849636
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that during that bisect the newer home-manager versions worked even on the commit prior to this change, I infer that the changes made here were not actually necessary for the version bump. If they had been separated out into a separate commit, it would have saved me a lot of time figuring that out.
