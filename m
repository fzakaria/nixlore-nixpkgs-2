From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytree: disable python2.7 as it requires enum (from python3.4+)
Date: Fri, 11 Sep 2020 16:43:17 +0000
Message-ID: <97761.c691200471@nixpkgs.nixlore.dev>
In-Reply-To: <97761@nixpkgs.nixlore.dev>
References: <97761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97761#issuecomment-691200471
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I give up I cannot disable the tests for python 2.7, I don't understand all the loops between graphviz and anytree ... it takes ages to compile and always fail, I let the official maintainer who hopefully knows better what it happening
