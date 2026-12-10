Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918952;
	b=OswuF2rlPhPybFrcqpZXYMeRDF6gP8zsp/yDppdFiYuYS/r6emQEmzDlz3sQ5zhVgzN4
	 DsjjuW7kUVfVaFf/MhPkWKClXqv41E1OYyy6M8xYbkxArYEdKDYGsdoIq0NZPtCGpP3aA
	 iYb2G5oGofvurhdoIWSKOogSo0nuUVIBCCr7TiKNzKm9tp/gLYBGRrvy+M2ggTqYJ33H5
	 IrORtohPZOUeTfM1hxn/FvYdUPSch3x0Clc9xMXSqnBCYDZSjRBAhX9pNkxIl02XHYI9K
	 x7ih33U5x7H1kAgBQVITg3HrRexa8j7gYTpY0tvoLlZyfIDcxZEP3gxh9VPQiwqytBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918952;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KrJOdZeolohkisAsWbXX6fgTBv3oSOYS+YSen/qtAl0=;
	b=v1wxdXw2OdF0Da/leRZzCQkL9TU2CyyPDvvK50UvG9wF/bCykeQpRECGo+cC3lotHmVT
	 PzUva97cAlfIpUEJvUxu6K6a+BhZb7LhLOakDgDqKQbYu6zQ95nCZ/BFtLEnF3Ght2nEN
	 52mAn+KE94QH76b5jW5T4UQYW074YfwSlIdtqDx8SBXg8xKnyrfvfBWwdqy7sxifOW3Tt
	 xeewgfK72TJ1LOLn4v7VU33wJPjSvAVdxkI/LnAAw7I2BYQCM4TQUygTtgjDe7Mfe13nz
	 QF8kzNuONsn3MPsaEF7z6crlKpgJSJ0reetwwIdFuGKG8kt9IAPhih0IFo1H2NF9YXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="c4Y1+ln/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E933B606A31A
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 16:09:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4Y1+ln/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CFFA1F0092B;
	Thu, 10 Dec 2026 16:09:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918951;
	bh=KrJOdZeolohkisAsWbXX6fgTBv3oSOYS+YSen/qtAl0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c4Y1+ln/822L+xQLj6DBnETz9rNni8sncMohftjxc1/ayOTyH0q7++Gvy8zjJlcpf
	 EHVuL2N1TFq39T/M+cjMMhRpuK4ozDHMxjMh0AH85YJj5gBaBofD4GAyG73FXeTHOo
	 5jb/FcgK0ZFkZdSIvH+W51KwmTkKGttOj/Kud0KmOzvjf2HrJg7pBg/dnd2d2Tr+An
	 LSZC1ZToygjyUUCD30csgLpUi5BZZp4sW+43ynMBY7Gdk35v+lT3EVYaqjWHtZm/Ok
	 4KWcdPM3vcjRcp53DhgmLgiIYjrA/gjIMXfQsgdSGcJcgUj41CijnJLi3Cl6Ptc9f5
	 tuyGJMSGrZaSw==
Message-ID: <sashiko-outbox-261549@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] net: wwan: core: don't expose ports before their
 driver is ready
Reply-To: sashiko-reviews@lists.linux.dev
To: "Loic Poulain" <loic.poulain@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261210-wwan-port-ready-v3-1-4ae398d98bc1@oss.qualcomm.com>
References: <20261210-wwan-port-ready-v3-1-4ae398d98bc1@oss.qualcomm.com>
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
Date: Thu, 10 Dec 2026 16:09:10 +0000

> Since it was added, wwan_create_port() registers the port device, so the
> port can be opened and started before the function returns. Port drivers
> only store the returned port pointer after that, and their RX and TX
> completion paths read it from that field. A port opened in this window
> can complete a transfer while the field is still NULL, e.g. in
> mhi_wwan_ctrl:
>=20
> CPU 0                               CPU 1
> =3D=3D=3D=3D=3D                               =3D=3D=3D=3D=3D
> mhi_wwan_ctrl_probe()
>   port =3D wwan_create_port();
>                                     open()
>                                     write() -> mhi_wwan_ctrl_tx()
>                                     mhi_ul_xfer_cb()
>                                       port =3D mhiwwan->wwan_port;
> [ ... ]
> Fixes: 9a44c1cc6388 ("net: Add a WWAN subsystem")
> Cc: stable@vger.kernel.org
> Reported-by: Sashiko AI <sashiko-bot@kernel.org>
> Link: https://sashiko.dev/#/bug/linux-417e8399-9176-44af-a374-208edd94f882
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-wwan-port-=
ready-v3-1-4ae398d98bc1@oss.qualcomm.com?part=3D1
