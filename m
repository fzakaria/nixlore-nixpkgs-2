From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublime4: init at 4107
Date: Sat, 22 May 2021 21:29:30 +0000
Message-ID: <124057.r666212102@nixpkgs.nixlore.dev>
In-Reply-To: <124057@nixpkgs.nixlore.dev>
References: <124057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124057#pullrequestreview-666212102
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works great for me, but the builtin `sudo` functionality doesn't work (see comment on `pkexec`); this is also currently broken on `sublime3`, so should not be a blocker to get this merged.

Reviewed-by: nh2 <nh2@users.noreply.github.com>
