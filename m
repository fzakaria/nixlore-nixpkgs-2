From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github/workflows/format-comment: init
Date: Sat, 01 May 2021 12:15:40 +0000
Message-ID: <121379.c830623144@nixpkgs.nixlore.dev>
In-Reply-To: <121379@nixpkgs.nixlore.dev>
References: <121379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121379#issuecomment-830623144
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if this goes a step too far. If there's a CI build failure, then whoever submitted the PR should deal with fixing the issue.

Maintainers can then simply ignore PRs with a :negative_squared_cross_mark:, rather than being tasked with fixing errors on behalf of someone else - it's not like they aren't overloaded with work anyway ;)
