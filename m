From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vita3k: init at 2022-10-09
Date: Wed, 25 Jan 2023 16:12:30 +0000
Message-ID: <195556.c1403862615@nixpkgs.nixlore.dev>
In-Reply-To: <195556@nixpkgs.nixlore.dev>
References: <195556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195556#issuecomment-1403862615
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The last issue you mention is an issue related to Vita3K not treating the executable directory as read-only and trying to write files to it. This is something that is being worked on as it's something that needs to be fixed to make Vita3K compatible with Flatpak, but it will need an overhaul of where certain files are created and read from during runtime and it might take some time.

@hobyst @EXtremeExploit So, I suggest we wait for that before trying to get this PR merged.
