From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: pass dependencies as environment variables
Date: Wed, 11 Jan 2023 10:42:21 +0000
Message-ID: <209562.r1243676225@nixpkgs.nixlore.dev>
In-Reply-To: <209562@nixpkgs.nixlore.dev>
References: <209562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209562#pullrequestreview-1243676225
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Makes sense to me, thanks.

Would you be interested in adding a Hometown package to Nixpkgs? We could then add a `services.mastodon.package` option to allow users easily to use Hometown instead of upstream Mastodom.

Reviewed-by: erictapen <erictapen@users.noreply.github.com>
