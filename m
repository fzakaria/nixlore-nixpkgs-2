From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashrom-stable: init at v1.1
Date: Thu, 23 Mar 2023 11:53:18 +0000
Message-ID: <217250.c1481056152@nixpkgs.nixlore.dev>
In-Reply-To: <217250@nixpkgs.nixlore.dev>
References: <217250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217250#issuecomment-1481056152
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should the new module in this PR be omitted in favor of using the existing package option under `programs.flashrom.package`?

Ah you're right, I forgot about this. We should definitely make use of this.
