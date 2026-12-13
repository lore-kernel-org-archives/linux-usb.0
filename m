Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185728;
	b=GR33ZVA9uZonW+AI4k+aRDkarQMNW9zOIAv6A2F6hUGooYdJny94JTHJOOemVeMpA2L/
	 Jwj3/BFwj3jQpbinmB8l4F5d1QnnJEw89UtB0ItQqUJz9g9BrJTQTkYsfZIqo9U5RaF31
	 72eCjJSUy6bakKW8ozi6OwUwniZPrBrv6ZOznXBtEzDC2K5yBeDoiL5h8Ce39HKiwbJrJ
	 uPPpbkTL4X06okRRrlJio9eZ50Jvpc3+NG8Cn3mYBdZbs0z/pXt2aaYwZYhOQidXKUf7e
	 ncEIImQ+ixEkF2JgW/35Z2K5x81+PU/rmyduGrS9qMb8ln3M4kLRNjQa3COogwr0CoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185728;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Last-TLS-Session-Version;
	bh=NsTS6M5stFw/7Wi04eNH4ErLngNeBs//UH1w0Amc+NY=;
	b=DA1viJu9jTVj5GftG1Bv2ig0qIpap7TF0Niq/s5nBNVmw2FlM0R0kOLatutcNczyFB+K
	 e6If25GpJaHN/IUlB+N0P4KHg1t1pVgj8y49USh3ywySZFa0QYa3W51EETpxHTJg2zNNU
	 XE7JYNilkCivePDZsrR/MkuVwJr0gUkNjN3Lx5mLW5PzlS7S0k9N0Aw/CpA6frVVJhN7y
	 Zn7MkwpvbMNUyC/FoRCUv3oU7lK+jeKemHW5GV/ta3GtcQ1ilbQ68VHBTbS/yTS+KP07P
	 4m6ZFOj/voTEEnf9G3ExPIrVb13Vil1WAfPFYUSImtG89YlFnQptFspTHiMqAj4OxFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=fXvjU8V6;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A06606A329
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 18:15:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77A06606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=fXvjU8V6
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 60DF0102500;
	Sun, 13 Dec 2026 19:15:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797185721;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=NsTS6M5stFw/7Wi04eNH4ErLngNeBs//UH1w0Amc+NY=;
	b=fXvjU8V6OEo/deereES62yMU5MKrhNqZwFSLC7LwsyOjKDw/IJnq1m/LxkgDKczwb03M+E
	lj3sTMdKnhIf6mF0fmLZ5RaNLduQatB5PDG5Y8WXEy9XuxPAyY7hw/ZsKCZzMrN9QIBsYl
	MSp5xW9+eIub9Zaalt3yfV0h02hJG/B36BxkZnrSe00sVCFBOPkW72gPLqqpQB3UlZq8qp
	rOklPdGCks8KrcdqEzZjmiqEocu0hL8S44Cjdnq+rz/tMhMzX94NE+jO2fR+eKQPwVYm2m
	aXeNP6YKM/h1D0E/schvSCxlEIzgOy7FxNpJftsui7aa6ppJ/UWQA4MCXJeWpg==
Date: Sun, 13 Dec 2026 19:15:17 +0100
From: Pavel Machek <pavel@nabladev.com>
To: dickson.wu@certik.com
Cc: cip-dev@lists.cip-project.org, Pavel Machek <pavel@nabladev.com>,
	Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>,
	Ulrich Hecht <uli@fpond.eu>,
	Michael Bommarito <michael.bommarito@gmail.com>,
	linux-usb@vger.kernel.org
Subject: Re: [PATCH 5.10.y-cip] usb: gadget: f_fs: copy only received bytes
 on short ep0 read
Message-ID: <ax7gtahLbrRbbNJY@duo.ucw.cz>
References: <20261127-cip-ffs-510b-v1-1-740c3a4fb9b3@certik.com>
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
	protocol="application/pgp-signature"; boundary="cwz0iCMn8vfDDQsd"
Content-Disposition: inline
In-Reply-To: <20261127-cip-ffs-510b-v1-1-740c3a4fb9b3@certik.com>
X-Last-TLS-Session-Version: TLSv1.3


--cwz0iCMn8vfDDQsd
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi!

> From: Michael Bommarito <michael.bommarito@gmail.com>
>=20
> commit 4e036c10e7f4df5d951c69cc3697bc8e209c6d02 upstream.
>=20
> ffs_ep0_read() allocates its control-OUT data buffer with
> kmalloc() (not kzalloc) at the Length value from the Setup
> packet, then copies that full len to userspace regardless of
> how many bytes were actually received:
>=20
>     data =3D kmalloc(len, GFP_KERNEL);
>     ...
>     ret =3D __ffs_ep0_queue_wait(ffs, data, len);
>     if ((ret > 0) && (copy_to_user(buf, data, len)))
>             ret =3D -EFAULT;
>=20
> __ffs_ep0_queue_wait() returns req->actual, which on a short
> control OUT transfer is strictly less than len.  The
> copy_to_user() call still copies len bytes, so on a short OUT
> the last (len - ret) bytes of the kmalloc() buffer --
> uninitialised slab residue -- are delivered to the FunctionFS
> daemon.

This looks okay to me.

Reviewed-by: Pavel Machek <pavel@nabladev.com>

I can apply it if it passes testing and there are no other comments.

Best regards,
                                                                Pavel

--cwz0iCMn8vfDDQsd
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCax7gtQAKCRAw5/Bqldv6
8hEhAJ4kYHxQtnbxlgy577vKnAlKC4kUYACeNAoG6nfZDc1obsIQ5gyQ4uDFwo0=
=3EEg
-----END PGP SIGNATURE-----

--cwz0iCMn8vfDDQsd--
