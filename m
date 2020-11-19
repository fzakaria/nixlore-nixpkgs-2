From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kaggle: unbreak, removing useless slugify dep
Date: Thu, 19 Nov 2020 06:52:53 +0000
Message-ID: <104178.c730169160@nixpkgs.nixlore.dev>
In-Reply-To: <104178@nixpkgs.nixlore.dev>
References: <104178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104178#issuecomment-730169160
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Normally, the replace calls stick to close enough versions, but yes a double check will be better.

I don't use kaggle myself, i took the hydra failing jobs and started to unbreak what I could
