From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] go_1_16: backport to release-20.09
Date: Thu, 18 Mar 2021 02:03:58 +0000
Message-ID: <116665.c801560038@nixpkgs.nixlore.dev>
In-Reply-To: <116665@nixpkgs.nixlore.dev>
References: <116665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116665#issuecomment-801560038
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really sure how I feel about this. I understand the need to access Go 1.16. Why not pull it as an overlay from unstable? That said, I don't feel strongly against it, especially that it does not actually become the default version. I'm not sure how others would feel about the lack of cherry-picking of commits.
