From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: remove hard-coded `allow-query` config setting
Date: Tue, 04 Apr 2023 05:31:54 +0000
Message-ID: <221108.c1495369790@nixpkgs.nixlore.dev>
In-Reply-To: <221108@nixpkgs.nixlore.dev>
References: <221108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221108#issuecomment-1495369790
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Technically this is a breaking change.

Why do you think it is? The PR doesn't actually change anything. It just opens the door for users to make a change by specifying allow-query themselves.
