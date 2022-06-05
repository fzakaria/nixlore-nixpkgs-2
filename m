From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamer plugins good: fix qt support
Date: Sun, 05 Jun 2022 11:25:07 +0000
Message-ID: <176294.c1146786967@nixpkgs.nixlore.dev>
In-Reply-To: <176294@nixpkgs.nixlore.dev>
References: <176294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176294#issuecomment-1146786967
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Accidentally we've duplicated this fix slightly differently without causing a merge conflict, at https://github.com/NixOS/nixpkgs/pull/176246 . I'm reverting my fix at https://github.com/NixOS/nixpkgs/pull/176378 .
