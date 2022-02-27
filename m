From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logrotate adds bloat to installation media closure
Date: Sun, 27 Feb 2022 09:20:30 +0000
Message-ID: <162001.c1053411861@nixpkgs.nixlore.dev>
In-Reply-To: <162001@nixpkgs.nixlore.dev>
References: <162001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162001#issuecomment-1053411861
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That would remove the need for mailutils for most setups including default, and still work for people who need it.>
> How does that sound?

Works for me! Should bring the size down to ~118 kB for logrotate sans mail.
