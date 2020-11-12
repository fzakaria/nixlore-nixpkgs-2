From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: default name to "" when root isn't a path in developPackage
Date: Thu, 12 Nov 2020 06:27:58 +0000
Message-ID: <103063.c725868305@nixpkgs.nixlore.dev>
In-Reply-To: <103063@nixpkgs.nixlore.dev>
References: <103063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103063#issuecomment-725868305
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a nice way to get the name of a store path (i.e. everything after the hash), perhaps that would be better than `""`. Either way that string is just cosmetic.
