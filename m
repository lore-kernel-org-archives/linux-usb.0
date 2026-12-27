Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798359889;
	b=CxDZ9t3zxeJAb32z94Iwdsia+alvfSAozOqZQ8RrpNeD+ysRkSsYV8+mjHf/SVv3qDmb
	 Wudktu6pch/LEHePrZo4tx1svPaEjBB6AAumcLs2WtJlduApowBUFADtLOZMhr8SB4XiF
	 iKt9AJdziCckQ/HARXxF6u+uAXImsu0uXNICMHlS0qpmQK96QGmX+5BPngRcFPRrR4C5U
	 JITJQtm/+LofkKMg3zEU4IbMivgCcSGTGtKr/Npk7yz+kFegDJxhCMZl+KISbdZ6tyl34
	 Vd9UHgfucZM6nX2xNx81I7pbuOXnKQIGV8pGFzKaqvcda5dCDiep0a6z6MBLYeDw0lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798359889;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZMmLBgQ6f6VaMGUGKuv8oq4uYrcymRPO46aXQlIW3gs=;
	b=kn+XlUbY5rqiT2j2UsAQSY19coEsOBuwNMZNAPJbkBSQcq6cR0xVciPczG8iposD1bGE
	 Lai9GENZAWiEKPITUUESzG6BfskeLxMizIEREKYDk+WPC+kmf6GIpNvK6HQ3b77G1Xzwb
	 YYfpLCfy2MKU68MxpAlFhjkF9gXd7ORpqegMruvCvDYjyXSRLuiC4RCiBba++Ww0eg/qy
	 32J/3Us1D4c/owEGX/xr1ElDjjBQzmf906A0B1NGvYgGYthVDJsT0oMCUE55vI3hipXsf
	 YhDB645tvf0mbEVouzCwtyIeihNvMg9hcB95l7z4/PTGqIzj0r8vchexY0sitS0X6Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MVKlbsJM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 625D7606A31F
	for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 08:24:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MVKlbsJM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2B011F000D9;
	Sun, 27 Dec 2026 08:24:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798359888;
	bh=ZMmLBgQ6f6VaMGUGKuv8oq4uYrcymRPO46aXQlIW3gs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MVKlbsJMN7E3lnM+DYnVnnzY1aAX1OK1J/UGzCACZ4R4fpsC4RC+syqpZtbSgG50n
	 fOVh2v/ABSTCEddXw8EzvCeDEY7Gd2YcUNTvMcPnTbZBdYHxr42maAe82dU50tIBT/
	 uxQxOrrDiQ8mNeTCuNrmUlZia2F7IAdauq0stP8nqkUU4837ZQo8tGsWJ/emExDe7B
	 FwRZhaGwa1ur+f/4P29iznLGrJ+XJ0EvZMCw1vlUV7uLlaMZ+t+0xVro2EMbzbe5PJ
	 8IEOwtfWDoUAbIY7Q1A2+0s4vM2xT5RzMJZ8/IRrwpZz+dzYk8ToTHBy911nFwrLtp
	 OWt9v902NPdMw==
Message-ID: <sashiko-outbox-289477@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: usbtest: avoid a divide by zero for isoc
 endpoints with maxp 0
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex Guo" <alexguo1023@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179835922763.1339598.209093005744163920@gmail.com>
References: <179835922763.1339598.209093005744163920@gmail.com>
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
Date: Sun, 27 Dec 2026 08:24:48 +0000

> iso_alloc_urb() computes maxp from the isochronous endpoint descriptor
> and multiplies it by a packet count that is at least 1. It then divides
> by it with DIV_ROUND_UP(bytes, maxp) without checking for zero. The USB
> spec allows an isochronous endpoint with wMaxPacketSize 0 (the usual
> zero-bandwidth altsetting 0), and the USB core accepts it without a
> notice in altsetting 0.
>=20
> get_endpoints() can pick such a descriptor for dev->iso_in or
> dev->iso_out, so running test 15, 16, 22 or 23 against a device like
> this hits the division by zero.
>=20
> Return NULL when maxp is zero. The caller already treats a NULL return
> as a failed allocation. The same kind of check was added to
> alloc_sglist() in commit 564e69893c63 ("USB: usbtest: prevent a divide
> by zero bug").
>=20
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: Alex Guo <alexguo1023@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179835922763.133959=
8.209093005744163920@gmail.com?part=3D1
