From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-wrapper: unset GDK_BACKEND with forceWayland
Date: Mon, 31 May 2021 01:22:58 +0000
Message-ID: <119804.c851106799@nixpkgs.nixlore.dev>
In-Reply-To: <119804@nixpkgs.nixlore.dev>
References: <119804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119804#issuecomment-851106799
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry to do this, but there's no possible chance you explicitly overrode the Slack desktop launcher to specify GDK_BACKEND=x11? Because that's recommended in places on the Internet and would exhibit itself like this, if I understand correctly.
