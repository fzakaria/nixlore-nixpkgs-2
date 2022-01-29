From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGo115Module: Remove
Date: Sat, 29 Jan 2022 21:50:07 +0000
Message-ID: <157317.c1024992882@nixpkgs.nixlore.dev>
In-Reply-To: <157317@nixpkgs.nixlore.dev>
References: <157317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157317#issuecomment-1024992882
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd very strongly prefer to remove all of `go_1_15` at once, it's odd to remove `buildGo115Module` and keep the rest.
