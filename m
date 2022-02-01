From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] go, buildGoModule, buildGoPackage: default to 1.17
Date: Tue, 01 Feb 2022 10:29:09 +0000
Message-ID: <154059.c1026692321@nixpkgs.nixlore.dev>
In-Reply-To: <154059@nixpkgs.nixlore.dev>
References: <154059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154059#issuecomment-1026692321
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still have a couple things to check but this basically ready to go, waiting for `staging-next` to clear first as it's fixing regressions on master. 

After that I'll do another check for any new/updated packages that need their vendor hash updated and should be good to merge.
