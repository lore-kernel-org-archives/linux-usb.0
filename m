Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001544;
	b=j1BdRrBpW6F2nwwgEMSQWTv/OwGJn2pujFG/PXfWHIdkXc1xfXd9SoiOX7pGl21NMtCU
	 +gRpkGip2kLkBDtk6h/KJx+/m3lBr3j/o1tOe8qEAuoaQ+PUqtilDXUSdRKwDc7zZuy2Q
	 kc7LydUdqm2vkT8p565q4DQEsxgYf7UaOKm3y12kaPQxDM8l+DhR1Z72fSrubd+e33/te
	 8H6RPB8yuxpQ/Fln1rOlvNe6ecqmAfktbLO+S9K36fjxkr62y4gZdNa+Z5R3f0fLxUWBh
	 KymAETQgGAKwvR9t3wKduC98lmQjsLhg5immtbUjjAPZdinEC7I7mOrYVD1gen7WJ8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001544;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KsLoVh9FqQsVZxaas/DPNZ/AFae24ezx1BOAyx1UJfI=;
	b=b+aMfZlJ8vwhW2JT4qyuHNiuqCa2z/yLoFW5o/eRgxEaSDC+h15iSh6sWnijX1ZrpCiW
	 3HV08akURmtp9KBm+GcKfl3ls4BgmoELDgl5VBO48CGY9SYQohA03sdpkpfgxir1B0AMg
	 9U+RmYUnWxUO0Im0f1pg55bWpeKNBgx6Wf6zJJ26UDO0idPGOankOc2upSc2r4jhu+23R
	 4vmQqEHtYhRCtKUN1vN5fROfR8CRGrCZUFLdHM/Afq3K8CcZbngnaS1ySDOWUq2kFgbnL
	 KoQH7R2NFd2log6auEV9ibtmQ60g71tZqK0+xdbVRJFto5hHbxK5V098SGUsag7jRhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Esf/DPoG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 702A2606A32E
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 15:05:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Esf/DPoG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2A3C1F01562;
	Fri, 11 Dec 2026 15:05:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797001544;
	bh=KsLoVh9FqQsVZxaas/DPNZ/AFae24ezx1BOAyx1UJfI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Esf/DPoGTXMflqKH/+0gkvuUzTZpqMsoA3SEzg8IMEgou4PlXlI7+Q2t9qEIUONl1
	 AQFmpd9bAj4IF7B3fmK7wdB4mdKni9AI419N/mij8YD2ZQbkYJLZzDTLhWQn06GNoZ
	 K8+us+5ayYXPCHpqOJuGv8p2PAQ82g4ZcXjxY1+rkjY4+5DHbnztksWsrNgajbKah+
	 itGJwaTtchV0f1VMqJ20ugfhUq0aYn0EirRwUMUKpHQAXkohxNAs9tWFjdwurPIhbf
	 IPUhaxOr9pAenK7mmK7VQFUoWwuquq1HpjDl6ne6tMVTzvL2LjdknSquQPnhXAIZ+S
	 Gw3Krg/8220sQ==
Message-ID: <sashiko-outbox-263775@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] USB: usbmon: initialize mon_bus0 before cdev_add()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, linux-usb@vger.kernel.org
In-Reply-To: <20261211145241.1633984-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211145241.1633984-1-yuanfuxie@stu.pku.edu.cn>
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
Date: Fri, 11 Dec 2026 15:05:43 +0000

> mon_init() publishes the usbmon character device before it initializes
> mon_bus0.  mon_bin_init() registers the device region with cdev_add()
> (drivers/usb/mon/mon_bin.c:1425), and minor 0 becomes openable there,
> while kref_init(), spin_lock_init() and INIT_LIST_HEAD() for mon_bus0
> run in mon_bus0_init() (mon_main.c:305, the three calls at :309-311),
> which mon_init() calls at :350, after mon_bin_init() at :347.
>=20
> An open() of minor 0 in that window goes mon_bin_open()
> (mon_bin.c:678) -> mon_bus_lookup(), which returns &mon_bus0 for 0
> (mon_main.c:330) -> mon_reader_add(), which takes mon_bus0.lock (:41),
> links into mon_bus0.r_list (:54) and takes mon_bus0.ref (:57).
> mon_bus0 is a static object (:28) that is still all zero: the lock has
> magic 0, and list_add_tail() adds to a head whose prev is NULL, so
> __list_add() stores through a NULL pointer.
>=20
> [ ... ]
> failure paths below them are unchanged.
>=20
> Fixes: ecb658d387dc ("usbmon: bus zero")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211145241.1633=
984-1-yuanfuxie@stu.pku.edu.cn?part=3D1
