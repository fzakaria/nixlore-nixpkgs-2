From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mattermost_6: init at 6.2.1, revert mattermost to 5.37.6
Date: Sun, 02 Jan 2022 15:16:56 +0000
Message-ID: <153141.c1003730918@nixpkgs.nixlore.dev>
In-Reply-To: <153141@nixpkgs.nixlore.dev>
References: <153141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153141#issuecomment-1003730918
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should do this because I'd rather not break people using unstable. I'm aIso not convinced we have enough contributors to warrant  maintaining different mattermost versions. If someone really wants the ESR line, we should pick it back up after the release the one starting with 6.
