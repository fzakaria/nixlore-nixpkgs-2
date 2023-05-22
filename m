From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: add packaging README regarding release versioning
Date: Mon, 22 May 2023 08:13:35 +0000
Message-ID: <224483.c1556749329@nixpkgs.nixlore.dev>
In-Reply-To: <224483@nixpkgs.nixlore.dev>
References: <224483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224483#issuecomment-1556749329
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the followup @yajo and @RaitoBezarius!

I think the main pending things for this are:

1. Getting the user-important details of the release policy in the manual (basically "Here's how to upgrade k3s + nixos stable releases in a supported way")
2. Updating the release-wiki to call out a ping to the k3s team / trimming of versions.

I think both of those can be done after merging this, so I think merging this still makes sense.
