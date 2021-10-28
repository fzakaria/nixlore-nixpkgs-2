From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] treewide: fix cffi-related cross-compilation
Date: Thu, 28 Oct 2021 16:25:29 +0000
Message-ID: <142301.c954005230@nixpkgs.nixlore.dev>
In-Reply-To: <142301@nixpkgs.nixlore.dev>
References: <142301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142301#issuecomment-954005230
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same feeling as Mindavi, the diff looks reasonable but I don't feel particularly qualified to review. Please consider unmarking this as a draft if you think you tested all that you could. We'll let some time for someone with more python knowledge to review this, but since this looks relatively low-risk for the non-cross case (mostly shuffling build inputs) I'm inclined to merge in, say, about a week if noone objects.
