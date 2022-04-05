From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No users.users.*.hashedPasswordFile option
Date: Tue, 05 Apr 2022 19:49:37 +0000
Message-ID: <165858.c1089255002@nixpkgs.nixlore.dev>
In-Reply-To: <165858@nixpkgs.nixlore.dev>
References: <165858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165858#issuecomment-1089255002
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wow, indeed. Thanks!

Given that the option is named so confusingly and that its description starts with "The full path to a file that contains the user's password." I think we should keep the issue, pending an option rename and a documentation improvement.
