From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.nix_2_17: init at 2.17.0
Date: Tue, 25 Jul 2023 02:22:25 +0000
Message-ID: <245279.c1648889278@nixpkgs.nixlore.dev>
In-Reply-To: <245279@nixpkgs.nixlore.dev>
References: <245279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245279#issuecomment-1648889278
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a good reason we're letting stable point to an older release?

Probably not a good reason but the last couple of nix bumps have had issues so I'm happy just adding the new version and bumping unstable, I'll leave dealing with the stable bump for someone else.

> we should also (finally) update the fallback paths

This is only if the stable version changes?
