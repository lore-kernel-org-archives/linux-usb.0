Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796257565;
	b=imPec/QSI8AT5uVQKEknIIaY41Jme4moNShh2MBUH4u8nOhwv+KUfptUQRnjHwHN7HWY
	 +JDHKIJ9IGvqtApnz4NPmtPxOXfba/1g8Is/l8QNwfwwfurtffrEDaQWu6X6bSY1Sw2Lx
	 +YQVRBAQ4qNl6qgVfJg6F36VDVAAAePIOsaFsVdA9vqOTbYNQixuTMSjUMgzI6JCS6VV8
	 f/OXLi8/LY8DYDe7aUzN2uBOnRdhfupv12Gzz8T3mXb2RXjN03FuJboiykZWfWTM+iPoA
	 YdrifvLWdG8TMX4DAyAhGlZBuR6/5gOAVJ2r7dZ/MPYZMFqZFW5KCROLx+qwD5lTPPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796257565;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=JzeKdTbsXN7TcYyIzasx3xac2bauLb3h8Ispabp72H4=;
	b=IK/R2g856lyDnDuW4haYjZ3barp107piyK5iMuGFQsCGuNM97C0rtHuEBvgHuzGhjPT4
	 0UY27HnlQYK/zIFvi5ivQbxhWAjDaXpGii+h8Ibpm9aLwBG8e1/3uSgDPdDeM0si+XkNn
	 Rlqs8wgJdtKh05q8TmG6kraIEfU3GtVltPIBkaijPbeYomZrQZK8RtHPj5xlt1+qyItb5
	 UwMTyNiLjg1a+Hi7ISSYKW1WUJ3Q8cuSXIhM2dDrS5a8dhwTkuQT4qDE5wwdvSNI8pCfS
	 QhnP2KsIWCSO8n5u+yvr/BJRDZHNqRqIvz8ETY+DqCFF6ck4saQjA4fa+XfBTlupYmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QR3yL6FK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFE67606A322
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 00:26:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QR3yL6FK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E2FC1F00893;
	Thu,  3 Dec 2026 00:26:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796257564;
	bh=JzeKdTbsXN7TcYyIzasx3xac2bauLb3h8Ispabp72H4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QR3yL6FKD3Jz2y4s6t9itkyYkeO0vtZqrYu6CCGkM6Qp8Tm/MnqGc3T6y2JDY7ptE
	 eigiv6vvDGCcejBL1X4L2PGejKjH8MnWbxmh0kseTUNVH9BY62+X70t2rS4quCZctJ
	 sMxbvdw0knAnbHo/bOAzK3FfpGhz7vDVQzwy3tL+LW3pIXeGMsCy8GqeDCUxQXwlvY
	 D8NTpTkpnMjtV73biTpC1zybwrX0xQCAR5JnQlgIw6IJzo1Pfdbva50H3wnBxT+RaY
	 js1OAPh1HR/EuRKNKxOWFOvvbxD5oyIO40fKEKT7Ra+Au2NcUdlQJwRs/1qA0B30Wq
	 +/WRXDxETXHHg==
Message-ID: <sashiko-outbox-246836@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: gadget: f_printer: take dev->lock on
 copy_from_user() failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jaegyun Lee" <dreams200260@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261203002008.1704433-1-dreams200260@gmail.com>
References: <2026112917-starship-petty-26cf@gregkh>
 <20261203002008.1704433-1-dreams200260@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 00:26:04 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

> In printer_write(), dev->lock is dropped before copy_from_user().
> When copy_from_user() fails, the error path returns the request to
> dev->tx_reqs without retaking dev->lock:
>=20
> 	spin_unlock_irqrestore(&dev->lock, flags);
>=20
> 	if (copy_from_user(req->buf, buf, size)) {
> 		list_add(&req->list, &dev->tx_reqs);
> 		mutex_unlock(&dev->lock_printer_io);
> 		return bytes_copied;
> 	}
>=20
> dev->lock_printer_io only serializes userspace I/O calls and does not
> protect dev->tx_reqs from tx_complete(), which concurrently appends
> completed requests to the same list under dev->lock from UDC giveback.
> [ ... ]
>=20
> Fixes: 25a010c8c1a5 ("USB: add Printer Gadget Driver")
> Cc: stable@vger.kernel.org
> Assisted-by: ZCode:GLM-5.4
> Signed-off-by: Jaegyun Lee <dreams200260@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203002008.1704=
433-1-dreams200260@gmail.com?part=3D1
