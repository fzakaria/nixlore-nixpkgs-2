From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.scikit-image: relax numpy dependency constraint
Date: Sun, 27 Aug 2023 04:31:59 +0000
Message-ID: <251708.c1694567236@nixpkgs.nixlore.dev>
In-Reply-To: <251708@nixpkgs.nixlore.dev>
References: <251708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251708#issuecomment-1694567236
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to merge this to minimize breakages because I'm quite confident that it fixes the current issue on staging-next (I have been fixing a lot of these issues in the past week since I introduced the change that leads to it). @yl3dy and others: if you review and leave any feedback, I will make sure to follow up and address it.
