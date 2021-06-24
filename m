From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scli: pass python dependencies directly
Date: Thu, 24 Jun 2021 09:50:49 +0000
Message-ID: <128000.c867501321@nixpkgs.nixlore.dev>
In-Reply-To: <128000@nixpkgs.nixlore.dev>
References: <128000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128000#issuecomment-867501321
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If @jonringer really advised for this pattern, I'd like to know his reasoning. I strongly advise against it because it prevents the use of `packageOverrides`.
