From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mattermost_6: init at 6.2.1, revert mattermost to 5.37.6
Date: Sun, 02 Jan 2022 02:04:32 +0000
Message-ID: <153141.c1003651483@nixpkgs.nixlore.dev>
In-Reply-To: <153141@nixpkgs.nixlore.dev>
References: <153141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153141#issuecomment-1003651483
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume this PR breaks your server as it would downgrade it again?

Also what about a mattermost-lts and mattermost-latest?

I think there is some work in a previous PR regarding building the webapp so search for that before starting.
