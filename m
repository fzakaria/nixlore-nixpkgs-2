From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scenebuilder: init at 15.0.1 + scenic-view: init at 11.0.2
Date: Thu, 28 Jan 2021 00:28:25 +0000
Message-ID: <110398.r577889678@nixpkgs.nixlore.dev>
In-Reply-To: <110398@nixpkgs.nixlore.dev>
References: <110398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110398#pullrequestreview-577889678
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`jdk` should be enough. In addition, `jre` isn't used in both expressions.

(Sorry for not pointing them out in a single comment. It was until you mentioned jdk that I saw the duplication.)
