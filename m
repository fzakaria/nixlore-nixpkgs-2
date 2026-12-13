From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.switchboard-plug-datetime: 8.1.0 -> 9.0.0
Date: Sun, 13 Dec 2026 06:37:07 +0000
Message-ID: <601363.c7667561686@nixpkgs.nixlore.dev>
In-Reply-To: <601363@nixpkgs.nixlore.dev>
References: <601363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601363#issuecomment-7667561686
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only reason this got a major version bump is animating location icon needs gtk4 4.20, which is not in elementary OS 8. so we can land this early.
