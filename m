From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_6_4: drop (EOL)
Date: Mon, 02 Oct 2023 16:58:35 +0000
Message-ID: <258569.r1653146191@nixpkgs.nixlore.dev>
In-Reply-To: <258569@nixpkgs.nixlore.dev>
References: <258569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258569#pullrequestreview-1653146191
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

As soon as #256638 is on master, this should be good to go IMHO.

We'll also need a strategy for testing_bcachefs on 23.05 because this needs to be backported as well.

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
