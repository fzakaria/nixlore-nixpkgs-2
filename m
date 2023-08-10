From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-conduit: 0.5.0 -> 0.6.0
Date: Thu, 10 Aug 2023 22:13:38 +0000
Message-ID: <248409.c1673987117@nixpkgs.nixlore.dev>
In-Reply-To: <248409@nixpkgs.nixlore.dev>
References: <248409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248409#issuecomment-1673987117
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> conduit[607632]: Hello, Timo here, Thanks for updating your Conduit. Starting now, you will receive notifications in this room for important Conduit news, like when a new release comes out or a new security issue was discovered. This works by sending a simple GET request to conduit.rs once per hour. You can opt out of this by setting allow_check_for_updates = false in your config. Have a nice day!

Do we want that by default? I don't think so, since this is basically telemetry.
