From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] truvari: 1.3.4 -> 2.0.2, add new dependencies & fix build
Date: Sun, 20 Sep 2020 11:22:03 +0000
Message-ID: <98283.c695775708@nixpkgs.nixlore.dev>
In-Reply-To: <98283@nixpkgs.nixlore.dev>
References: <98283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98283#issuecomment-695775708
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, this is because #98250 was merged, which was my alternate take on this problem. That's good, because I can easily fix this one up, get it in `master` and then choose whether to port just the basic fix to 20.09 or bring the bump too.
