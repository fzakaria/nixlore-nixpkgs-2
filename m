From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-21.05] openssh: Fix CVE-2021-41617
Date: Thu, 30 Sep 2021 21:54:39 +0000
Message-ID: <140085.c931732100@nixpkgs.nixlore.dev>
In-Reply-To: <140085@nixpkgs.nixlore.dev>
References: <140085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140085#issuecomment-931732100
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TBH I would have just taken the patches in-repo (and taken the opportunity to merge them into one). After all, the stable branch is a "dead-end" and it's not as though we have to worry _that_ much about continued growth from in-repo patches.
