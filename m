From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix chicken packages 5.chicken eggs darwin
Date: Wed, 12 Apr 2023 09:34:22 +0000
Message-ID: <225811.c1504964503@nixpkgs.nixlore.dev>
In-Reply-To: <225811@nixpkgs.nixlore.dev>
References: <225811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225811#issuecomment-1504964503
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe remove allegro as broken in this other PR so we can merge without order.

I guess there'll still be a conflict, since `broken = ...` is just 2 lines away from `allegro`...
