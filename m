From: "wirew0rm" <wirew0rm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scenebuilder: "Could not find or load main class com.oracle.javafx.scenebuilder.app.SceneBuilderApp"
Date: Thu, 22 Jun 2023 22:13:34 +0000
Message-ID: <238902.c1603379877@nixpkgs.nixlore.dev>
In-Reply-To: <238902@nixpkgs.nixlore.dev>
References: <238902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238902#issuecomment-1603379877
X-GitHub-Login: wirew0rm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NobbZ found the change that broke scenebuilder (and also scenic-view) and added a PR to fix them. Feel free to test and review.
