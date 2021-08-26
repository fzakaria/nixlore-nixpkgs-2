From: "BentonEdmondson" <BentonEdmondson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Selenium `'geckodriver' executable needs to be in PATH.` while packaging a Python script
Date: Thu, 26 Aug 2021 14:05:21 +0000
Message-ID: <133541.c906444279@nixpkgs.nixlore.dev>
In-Reply-To: <133541@nixpkgs.nixlore.dev>
References: <133541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133541#issuecomment-906444279
X-GitHub-Login: BentonEdmondson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will try this as soon as possible, but I don't think it'll make a difference because `selenium` already has `geckodriver` in `propagatedBuildInputs`
