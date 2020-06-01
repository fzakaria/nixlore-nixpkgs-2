From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/stale.yml: quote labels
Date: Mon, 01 Jun 2020 05:28:45 +0000
Message-ID: <89278.c636620755@nixpkgs.nixlore.dev>
In-Reply-To: <89278@nixpkgs.nixlore.dev>
References: <89278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89278#issuecomment-636620755
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bot doesn't consider draft PRs to be different currently.

Having a WIP label and adding that to `exemptLabels` would be the closest we can do for now.
