From: "Trufax" <Trufax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latest ansible fails to run with "unsupported locale setting"
Date: Thu, 29 Feb 2024 13:21:36 +0000
Message-ID: <223151.c1971126757@nixpkgs.nixlore.dev>
In-Reply-To: <223151@nixpkgs.nixlore.dev>
References: <223151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223151#issuecomment-1971126757
X-GitHub-Login: Trufax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fix works but everyone must be clear this affects the whole system. It can have side effects on other applications as well so use it with caution.
