From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-c-cal, aws-c-io: fix on big sur
Date: Fri, 12 Mar 2021 16:37:30 +0000
Message-ID: <116022.c797607880@nixpkgs.nixlore.dev>
In-Reply-To: <116022@nixpkgs.nixlore.dev>
References: <116022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116022#issuecomment-797607880
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually this doesn't fix what I thought it would fix - /System/Library/Frameworks/Security.framework/Versions/A/Security is still linked.
