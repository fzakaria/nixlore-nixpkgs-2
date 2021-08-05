From: "notgne2" <notgne2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package removal request
Date: Thu, 05 Aug 2021 07:17:30 +0000
Message-ID: <132610.c893226024@nixpkgs.nixlore.dev>
In-Reply-To: <132610@nixpkgs.nixlore.dev>
References: <132610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132610#issuecomment-893226024
X-GitHub-Login: notgne2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peppy I'll bake up a script which makes our version use hashes from the AppImage equivilent to the revision ours is being built with if that sounds best, idealy you would switch the system out for something not involving any binary hashing at all, but another way of working with us here is if we are able to submit our hashes to you for whitelisting on your end, though I'm not sure how well that would work accounting for delays and whatnot.
