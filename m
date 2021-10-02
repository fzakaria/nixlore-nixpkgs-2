From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ibconfig: 1.7.2 -> 1.7.3 (#127633) causes sslh to be unable to parse configuration files
Date: Sat, 02 Oct 2021 08:46:00 +0000
Message-ID: <129450.c932715541@nixpkgs.nixlore.dev>
In-Reply-To: <129450@nixpkgs.nixlore.dev>
References: <129450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129450#issuecomment-932715541
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be fixed by #138614 according to the release notes: https://github.com/yrutschle/sslh/blob/3fb1201b3fbd7a3f8ba743a002b6d29c424abc0f/ChangeLog#L28
