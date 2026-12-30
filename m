Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643694;
	b=Ek69JOg67hfKP4FV03x+ohN7eTrWXefYvRADVZqX7Ll2+LKsBAnDu5fkF+X7u0JqhTAb
	 PqD7O6satMe//OHGdeYRz2IWFvhLfv6Ek2xv2pOzCpCRUmZ2wMIpEdgqSuQXkSIAtIo6s
	 dRGKGARbP4VVE6wgE3CN/0UwE/COV8h61NxWcUilbMYzMsMC3iXZqxU+qXFsFsZmLhTRD
	 uv3RFVV3oG0BKxbi8r2uhxAka+fSk/JZSRK30CgWCOAGXTZiPzR1rgO3jtaV8063b2ie5
	 goZcN0IthekMUxCKkX54zg/dv8yP1v619SMV+1cZvOh/pwtd1s+j9zEw65xXT40f0mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643694;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=411YABLZvsYFC4hTHd5jlsMzxCQPJk7Mu9nEL7YhMMM=;
	b=Ama5dj/VErUUlMCimo2u/87rqoU8RXKJj5S88ZXgA+n1gEliHXde7t8iknwJOoTRAgYT
	 pA8PdpUNfJfRCATvV1EvltkWcylLY/C19zjvCTp4uVFOfdczlNBFY8TMdf4FCkeK6VptF
	 /GisZz93iUfOMptJCLV5h0q9QUcxpI0zqgqXb51518s7XXXgp6WcD7XuUPtdF+4RJUg/l
	 8Vf1hoVRvjprdtOo0ccsHprS0oJbpD3bEj4Sj1mCsPqENVQo7svrLOUoRV7njGxznnmY1
	 WGNh06lY3moFzU1NwJ6kvIZ27+V6HqqwyZD1WabDcghhf00TJmni1AU6UX08pl3GRaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jiD0Il+h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED077606A31F
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 15:14:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jiD0Il+h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B0D71F000D9;
	Wed, 30 Dec 2026 15:14:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798643693;
	bh=411YABLZvsYFC4hTHd5jlsMzxCQPJk7Mu9nEL7YhMMM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jiD0Il+h72eR/fFEc+MRiHTNO4ng6EHC5n4JzQx3FTMvTEPD14WbVywE/OCN0nFzA
	 PHagj2LyOFekiTiNv7ePhzgYbUX+9808xCIl2bip2lgzDYA/1+K8SVMYs4IEG+LQMX
	 s881kfohcQcac40u8JngjxCfwCpOzXTSWqn+2iXVjyrRcQorCi18JQ47Hn6j8A+5HQ
	 E6l2KxlsAoJemBC8sk/NnUKKhLOlrCB3vxdHzHxsp+S1dd3Z5VGCkv9bZjuY8cMwTk
	 tfzSxaF8LfLSOwlDoRdv/0z3+uR1J5eR3uMlEP3Eh79gC58yJVI+xvqREQeIE5gBDa
	 o3YlxEUMqp/rw==
Message-ID: <sashiko-outbox-292973@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] USB: usbsevseg: bound the sysfs text read
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yige Jiang" <yigejiang86@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261230150918.17894-1-yigejiang86@gmail.com>
References: <20261230150918.17894-1-yigejiang86@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 15:14:52 +0000

> From: Xuanzhe Yu <xuanzheyu6@gmail.com>
>=20
> The text attribute can store a string that fills the display buffer. The
> sysfs read uses an unrestricted string conversion, which requires a
> terminator beyond a full buffer.
>=20
> Bound the string conversion by the array size so the full display text
> remains supported.
>=20
> Our static analysis tool, currently under development, reported this
> issue.
>=20
> Fixes: eb86be5424d4 ("USB: Added driver for a Delcom USB 7-segment LED Di=
splay")
> Signed-off-by: Xuanzhe Yu <xuanzheyu6@gmail.com>
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230150918.1789=
4-1-yigejiang86@gmail.com?part=3D1
