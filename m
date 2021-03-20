From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] macfuse-stubs: replace osxfuse 3.8.3
Date: Sat, 20 Mar 2021 07:26:09 +0000
Message-ID: <116958.c803265411@nixpkgs.nixlore.dev>
In-Reply-To: <116958@nixpkgs.nixlore.dev>
References: <116958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116958#issuecomment-803265411
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like I missed a few packages that depended on osxfuse. I fixed those and checked that these additional packages works with macfuse.
