From: "alesya-h" <alesya-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pianoteq.{stage-trial,standard-trial,stage-6,stage-7}: init at 7.3.0
Date: Wed, 30 Jun 2021 03:56:39 +0000
Message-ID: <91254.c871076353@nixpkgs.nixlore.dev>
In-Reply-To: <91254@nixpkgs.nixlore.dev>
References: <91254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91254#issuecomment-871076353
X-GitHub-Login: alesya-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mausch could you please change the commit text to match what ofborg expects: https://github.com/NixOS/ofborg ?
I believe it should be `pianoteq.{stage-trial,standard-trial,standard-6,standard-7}: init`. This way our CI will be able to pick it up correctly.
