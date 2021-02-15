From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualization/amazon-init: enable option
Date: Mon, 15 Feb 2021 18:58:31 +0000
Message-ID: <112332.c779400180@nixpkgs.nixlore.dev>
In-Reply-To: <112332@nixpkgs.nixlore.dev>
References: <112332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112332#issuecomment-779400180
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mkaito: Very good point. Thinking more about it, the script override doesn't solve my problem, but a more powerful script would. (I still need the `enable` option though.)

I have removed the script option from this PR and will propose an improvement to the script in another PR.

Please take another look.
