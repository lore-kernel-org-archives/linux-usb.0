Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796127195;
	b=lrj+QtBsu8cq2/9gjk38NLYcGto2E/qezJ7DxYT/p47Ue8fN5pSqOXkvcJHgJdwPeQW7
	 nAb09QQopnuOXvFHL4beE0Psx4T2iIEhMHTYYlunCe1cNKoBCquHeekd+tPooN8ioylAL
	 ch+zFEvntQ+GXHgDxqIo+cHPdJRI61jOMjo/TSpEL6m1sGHedhMrWcV5gzC4nmKUfKi+V
	 I9Zf0zhQdaTOoZr3UnGWjdPSJpvoSd/jJxtPkKk2C4rIty2STb0kuGCWHQFaOe6JDAHnh
	 /v9kf/qSUQNu9wpZFN3uTVe8pw8ufXWzKQtoUDa258kkXkkH06doZsfknBjpGKzaqlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127195;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Last-TLS-Session-Version;
	bh=uxnFlnql5C3KnnWgjMVPETEYuG8GfORVzJsyY8AXGso=;
	b=rjCYxaFOYrUZQ1KVjrvQgOatj3N8V1j3qUrUEtI+anhxLySty6+3p1yClk/UrVs98K6B
	 0UfExEjvquSnqQkPeZtjF2VkM7KJZyj/xbxRLhfBomdi9ByjuWsW6aNs5sLCJ63amdFhv
	 i12nvMGEzSnQiOwxnyQuCErY55zaNDWc9Tn9ik1ah6PJ81NUNfaxSwXaRZ8JQuzLIHMi6
	 RNfH0vlP84ohWx6ZC9on0iiO4U99+qYSKAEuHLPilC/o/N6w6/lSY08w1U3ixfaHzTlhY
	 IO2zPN3qHJ7o+v9beR+y3TFX+kYc7XyZctqlwJ/5tlvU6hpdkE7hgssfl4Ja6mg4Zzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=bW75hoMv;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E25606A329
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 12:13:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1E25606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=bW75hoMv
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 090C010E4D3;
	Tue, 01 Dec 2026 13:12:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1796127182;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=uxnFlnql5C3KnnWgjMVPETEYuG8GfORVzJsyY8AXGso=;
	b=bW75hoMv+acLwmtAVymYNIxKWh2MZb7XL3nQnX+JnVpq4tVYpS20HNmQenWNTWFeZWTFXG
	4TsrkCUvzqeKo/EQWUgHpQB/jF41n8E85hIHqfBFsG50e7SjS0BnQNFgfiYyhB4YKEhgnJ
	10eTdmKy4Z233PPprA/DMOMWbG1CgmDgbvH39Ei5/p52AX0jerEXe52Bg91tJh18w6oWP3
	x8gUmfOr770z2Mp6XguZ1zzPHiutU3/k375+jr4LaSYjO68enm1BdEEIoJudATwoiL9sKR
	ehCgcXJAfWck+oVc6tQbJR4tNOiC0RHBvXlfMLgJaR1DsSxopjdMZnQJ0fgVyQ==
Date: Tue, 1 Dec 2026 13:12:56 +0100
From: Pavel Machek <pavel@nabladev.com>
To: Dickson Wu <dickson.wu@certik.com>
Cc: Greg KH <greg@kroah.com>, cip-dev@lists.cip-project.org,
	Pavel Machek <pavel@nabladev.com>,
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>,
	Ulrich Hecht <uli@fpond.eu>,
	Yongchao Wu <yongchao.wu@autochips.com>, linux-usb@vger.kernel.org
Subject: Re: [PATCH 5.10.y-cip] usb: cdns3: gadget: fix state inconsistency
 on gadget init failure
Message-ID: <aw65yAwnicbSFB0m@duo.ucw.cz>
References: <20261127-cip-cdns3-510c-v1-1-56e5faa149b9@certik.com>
 <2026112729-zips-gargle-7886@gregkh>
 <awn_K39uYLTg9DWv@duo.ucw.cz>
 <CAFaZ9eqp+wcnP=phoPmyBoeZQP5mfMw9ZDODwSJqkNb6_hxSZw@mail.gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="AaWokJTu7dyBA7Rx"
Content-Disposition: inline
In-Reply-To: <CAFaZ9eqp+wcnP=phoPmyBoeZQP5mfMw9ZDODwSJqkNb6_hxSZw@mail.gmail.com>
X-Last-TLS-Session-Version: TLSv1.3


--AaWokJTu7dyBA7Rx
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi!

> > Could you share some kind of motivation / background why are you doing
> > this? Do you have product using -cip? Or is it just AI advertising?
> >
> > There will still be 5.10-stable releases, no? This is not -cip
> > specific, so I'd preffer this to go there.
>=20
> Fair question. No product on -cip, and nothing to advertise. I'm a
> security researcher, and I've been going through security fixes that
> reached mainline and the newer stable trees but never made it to the
> older ones downstreams still build on.

Thanks for answers!

> I was sending the 5.10 ones to stable, but Greg said on stable@ earlier
> today that 5.10.y has had its final -rc and won't take anything more.
> That's why I moved them to -cip, since that's where 5.10 keeps going.
>=20
> If these aren't useful for CIP, just say so and I'll stop sending
> them

Ok, let me take a look. It looks like we'll need to start
self-mainintaining 5.10.

I'll review your patches, and likely we'll apply them.

But I'll ask two things:

a) only backport fixes for bad bugs. "user can gain root"
counts. "random data corruption" counts. "root can crash machine" or
"bad dts can result in memory leak"... lets ignore these.

b) write one or two lines in the footer why the bug is bad. "malicious
machine on local LAN can crash system" would be good explanation.

Thanks and best regards,
								Pavel

--AaWokJTu7dyBA7Rx
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCaw65yAAKCRAw5/Bqldv6
8mOrAJ95Pg335sgVCr9lMhX6OBB1Lkv1KQCfWzF68js32W4J9Gs7bRwBYGkaiLM=
=4XON
-----END PGP SIGNATURE-----

--AaWokJTu7dyBA7Rx--
