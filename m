From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Fix #91570 cassandra driver
Date: Thu, 02 Jul 2020 13:00:13 +0000
Message-ID: <91662.c652991095@nixpkgs.nixlore.dev>
In-Reply-To: <91662@nixpkgs.nixlore.dev>
References: <91662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91662#issuecomment-652991095
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer can you have a look again? It seems like the tests could work, I just needed to update the format a bit. But I'm getting the dreaded `protocol not found` error again. (https://stackoverflow.com/questions/40184788/protocol-not-found-socket-getprotobyname) You were able to vanquish it before, I think, maybe you can say how to do that here?
