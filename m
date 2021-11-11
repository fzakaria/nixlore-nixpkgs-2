From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ouch: don't use vendored sources
Date: Thu, 11 Nov 2021 16:20:15 +0000
Message-ID: <145495.c966436104@nixpkgs.nixlore.dev>
In-Reply-To: <145495@nixpkgs.nixlore.dev>
References: <145495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145495#issuecomment-966436104
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way we can dynamically link against libraries that are already in nixpkgs and get security updates that way
