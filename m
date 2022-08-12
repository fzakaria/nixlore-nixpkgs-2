From: "cleeyv" <cleeyv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jitsi: update
Date: Fri, 12 Aug 2022 15:41:14 +0000
Message-ID: <185033.r1071276671@nixpkgs.nixlore.dev>
In-Reply-To: <185033@nixpkgs.nixlore.dev>
References: <185033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185033#pullrequestreview-1071276671
X-GitHub-Login: cleeyv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I did another test deployment from this update branch and it also worked well. I did run into the intermittently recurring bug described in issue #117212 but since this bug has occurred in previous versions as well I doubt that me encountering it during this test had anything to do with this update in particular.

I also again tested curl commands from the new and old videobridge update scripts and confirmed both the new bug and the new fix.

Reviewed-by: cleeyv <cleeyv@users.noreply.github.com>
