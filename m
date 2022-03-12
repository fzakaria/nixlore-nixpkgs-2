From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] logrotate: update to freeform
Date: Sat, 12 Mar 2022 01:17:52 +0000
Message-ID: <162063.c1065777631@nixpkgs.nixlore.dev>
In-Reply-To: <162063@nixpkgs.nixlore.dev>
References: <162063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162063#issuecomment-1065777631
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry -- I think I prefer to err on the safety side with the defaults, this PR in itself shouldn't break anything so let's leave it as is unless others feel strongly about it. We can leave the missingok/notifempty -> create change to a later PR if someone thinks it's important

@aanderse any comment on the new version? What schedule would you want to move forward? 20.05 is getting close, so would be good to merge it this month to leave some room for adjustments when things will go wrong
