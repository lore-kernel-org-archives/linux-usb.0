Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798895396;
	b=tFaJKVJL1fAgojxINu+c1WVMlTWA6ZgtE+pBkDpfZ4Sb6537Or1EG9fkQto+3jBHEcL9
	 XtrDLzdEZOUyyU2ydZR2kE4LCNL1lULh8d2RH6mPDlx18i5pwWWIDOAwy4SM8qKaUJ+Ah
	 /0MzfKBrPP9+it4NDHA84eNW8NrT3fo4xNsfGU7m7SjGsVHNVnVDmyy06dDMi7t0w3HN1
	 Q4F/N6P7KjW1kfIB3u7rRVJLI7NczJ3A8eZFQQvKV3XZ/sR3HXoLU+EKG/ILS3Agd4UKM
	 1/xOm9DMDiq0tUxZiRSRIRGsIa4JSwoD/wZZXIlZjgeIpuXxmhTRIB9pEfZDMSpCFvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895396;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=l/EzPd/u20DSF0kmyba25Nc4Iert37CElacBq7bzbv4=;
	b=cskoYbg3HN0cVjwKNTjt64pOXuLX6pHK2+EY+GYQTh34+ENdenJK6NEzyzZiUQU2sSMn
	 JO6nd90CizYNcacaGcCtq/EZ9eiyQOxajdZiMHTjiPdIo6oF1LJU5vg2o8MJspDSfKQWh
	 6kZ3wkFaUvyBUoAp+zxJvj6I7cWpHO4qTl89o/DrWiMMjeaP8/YHMD3/7IXSvIgCrEB6t
	 6HLkS+180/+MQKY3eDCTFl9EiRnxO+SlnQtaultmfgUCYpWtlrpSwVglAG2b8gxz9uncs
	 C+uor5sasmJXLLeQ6KUO6WYCtL71txMwib5Nb1TWOA7rY/urR8hC+pKDnhMv5oW/n+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NyiOwhUG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D87C7606A31F
	for <linux-usb@vger.kernel.org>; Sat,  2 Jan 2027 13:09:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NyiOwhUG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63B5E1F000C4;
	Sat,  2 Jan 2027 13:09:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798895396;
	bh=l/EzPd/u20DSF0kmyba25Nc4Iert37CElacBq7bzbv4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NyiOwhUGO2TtcEKwZMWdgcxJ+ZzzHsldAFrSC03GMVVSahdKMheZoFaRX4KkNMdi/
	 fEEHt8ABRAkzyM71EG5uEx+CChXPGabNNpwDaQoKKB75wz/Ig/2XNUtsxgV3X4POxt
	 JcWGAQZiO6LNPqlZBQqFtoDaybPBCSzIWfdv/6iVqbgXMFE3JEPcXXRhnlTnWGizA/
	 kvE3Fa09zjdw+Cifh4xeT3y7RF47e4stgeM6JZYA6itFdJWCKdiJDdoHsM0Tx9sALS
	 6Z9TmApNBWknnDNymvrUPe2z6f+rdVpoujTSYUDydKx/QzxA2f0ySyAGbKq//Jrk91
	 1diPLXZvfTGSA==
Message-ID: <sashiko-outbox-295440@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: misc: onboard_usb_dev: Do not use the driver data
 of the USB device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Utsav Balar" <utsavbalar1231@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20270102130049.1fdac24fed350561@lapis-mainline>
References: <20270102130049.1fdac24fed350561@lapis-mainline>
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
Date: Sat, 02 Jan 2027 13:09:56 +0000

> onboard_usb_dev binds to the XMOS XVF3500 voice processor as a USB device
> and stores its struct onboard_dev as the driver data of the usb_device.
> snd-usb-audio binds to the audio interfaces of the same chip, and
> usb_audio_probe() stores its struct snd_usb_audio in the driver data of
> the usb_device as well. Whoever probes last overwrites the pointer of the
> other driver, which then uses it as its own type.
>=20
> At boot, snd-usb-audio is usually loaded after the chip was found, so it
> probes last. When the chip disconnects, snd-usb-audio frees its structure,
> then onboard_dev_usbdev_disconnect() reads the freed memory and crashes:
>=20
>   BUG: KASAN: slab-use-after-free in onboard_dev_usbdev_disconnect+0x2ec/=
0x3a0 [onboard_usb_dev]
>   Unable to handle kernel paging request at virtual address dfff800000000=
006
>   pc : sysfs_remove_link+0x30/0xb8
>   lr : onboard_dev_usbdev_disconnect+0x104/0x3a0 [onboard_usb_dev]
> [ ... ]
> device_release_driver() returns, which onboard_dev_remove() depends on.
>=20
> Fixes: ef83531c8e4a ("usb: misc: onboard_dev: add support for XMOS XVF350=
0")
> Cc: stable@vger.kernel.org
> Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102130049.1fda=
c24fed350561@lapis-mainline?part=3D1
