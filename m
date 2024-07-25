From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: kitchenowl-backend
Date: Thu, 25 Jul 2024 11:49:13 +0000
Message-ID: <240554.c2250136841@nixpkgs.nixlore.dev>
In-Reply-To: <240554@nixpkgs.nixlore.dev>
References: <240554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240554#issuecomment-2250136841
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mlxtend uses a to old version of scikit-learn which results in me being unable to package it when running the tests. I have a kitchenowl running without the tests, but not sure that is a good/working idea
