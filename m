From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix indentation
Date: Wed, 17 Nov 2021 22:06:53 +0000
Message-ID: <145841.c972126344@nixpkgs.nixlore.dev>
In-Reply-To: <145841@nixpkgs.nixlore.dev>
References: <145841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145841#issuecomment-972126344
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SPARQL doesn't seem to be indentation sensitive and it was already using mixed indentation, so this seems to be an improvement. It also isn't a critical script, so both probability and impact are low => lgtm.
