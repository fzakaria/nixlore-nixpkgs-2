From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] offlineimap: remove optional insecure kerberos dependency
Date: Thu, 23 Jun 2022 18:15:20 +0000
Message-ID: <178728.r1017454670@nixpkgs.nixlore.dev>
In-Reply-To: <178728@nixpkgs.nixlore.dev>
References: <178728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178728#pullrequestreview-1017454670
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

What is the motiviation behind this change?
What makes Kerberos authentication "insecure"?

Did you assert the full impact of possibly cutting users off of their mailboxes?
If so, would this not warrant some form of warning/informing message to the user?
