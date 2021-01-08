From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monado: init at 0.4.1
Date: Fri, 08 Jan 2021 17:43:10 +0000
Message-ID: <108577.c756901697@nixpkgs.nixlore.dev>
In-Reply-To: <108577@nixpkgs.nixlore.dev>
References: <108577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108577#issuecomment-756901697
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> did you mean for me to rebase as well as resolving the (logical) conflicts?

Yes. Pull in the latest master (your master is 29 commits behind) and rebase on top of it resolving all the conflicts.
You can force push to the `joe-xr` branch - it will update the PR https://github.com/NixOS/nixpkgs/pull/107001 automatically. We'll review the changes afterwards.

Sorry for causing this mess, but rebasing should not be that big issue.
