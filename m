From: "wirew0rm" <wirew0rm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scenebuilder: init at 15.0.1 + scenic-view: init at 11.0.2
Date: Mon, 08 Feb 2021 19:48:44 +0000
Message-ID: <110398.c775399015@nixpkgs.nixlore.dev>
In-Reply-To: <110398@nixpkgs.nixlore.dev>
References: <110398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110398#issuecomment-775399015
X-GitHub-Login: wirew0rm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolved confilcts and checked using [nixpkgs-hammering](https://github.com/jtojnar/nixpkgs-hammering). Resolved all issues, except for the custom phases, I think for gradle it is reasonable to use custom build an install phases.
