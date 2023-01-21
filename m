From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jellyfin cannot stream data since 22.05
Date: Sat, 21 Jan 2023 22:50:30 +0000
Message-ID: <178123.c1399348325@nixpkgs.nixlore.dev>
In-Reply-To: <178123@nixpkgs.nixlore.dev>
References: <178123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178123#issuecomment-1399348325
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this can be closed since NixOS 22.11 has an updated/fixed jellyfin. Unfortunately for existing users, encoding.xml needs a one time manual edit like [the comment above says](https://github.com/NixOS/nixpkgs/issues/178123#issuecomment-1159814884).
