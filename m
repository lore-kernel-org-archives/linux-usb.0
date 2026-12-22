Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797979066;
	b=qiTGqy7GaRf/h6wsqZ2S8gsjePI8Xyk9Q/wZIPrcQJLpioowCOa0X0b1lfX7hTnbZfWK
	 vcvlJIc5pB9FIwfvGJqFF4nH5/w8xWlhhtdPcWXmQOgMvztcRVDdzPJXRlhw271bxgfJB
	 iDCXtx/L/F93V05XhT2srM/rsSGHHKSVwgF2+RLTUleJ7XskKVTHsrYGvNq/laf0qkvK2
	 wVjZG+QTzY6yNIMxhqxYyYy+XIxBh5wXvbQ1TtWh9VDwF6MaSCpoA8TaTs0xF6FKXJDBU
	 mbmg86yRF5YBADml+CBtgDNiFqY5Y7W0ubx1ytxgYworhJZyxJBiVsCUf8yP/E5Upfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797979066;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FCyQH/ALKH9cosmZTr5cghwZfT2QtA9HQdOb3hLfP9Y=;
	b=nlqm1sVEbG8WZ2dxH/p6gFhAPpzbQRHQZwHSYMXq3Uvamvhk93v+EaVsEZn3OnBKhmBk
	 YkZ02qGtb7Go3DX8kF8C4W89sB/zYq/9VsEYDPKlM4pKAnpaqkqLF5ziG+GfXRyXJJE68
	 u7kDEiWrDGftROnP0TuZA0FbH6cDM3PkoDZHn4eDAXopCQ3UV3+ON2e62LR5mVO9V6xDz
	 gyOsajzDHHDCR5kVbwOX2B25nzKDpaLRvNqvsjIWjF8l4fL8eW0qCpV5rr5N3odqyQJB2
	 LRgrBmLcwJyGGJV/I/67Ip2rR6aMIHU1v+n69kE4QzpZ4pl8rVFjUYSvCRKOnfRsJ/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ghiq28uy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E662606A31A
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 22:37:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ghiq28uy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEE9B1F000DA;
	Tue, 22 Dec 2026 22:37:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797979065;
	bh=FCyQH/ALKH9cosmZTr5cghwZfT2QtA9HQdOb3hLfP9Y=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Ghiq28uySp4x+bfA/EQ0wBZVjBZhml01k7JGAKQSnusBK36wxJ9RoIi8D4JgOyVeT
	 bWPjsSBBTWmj6wUOO1eZp8ti7rLDg3U/EgDLXrRug6wZMiU0bTTt31KAOuXr/efgEW
	 gEqlxo7mWvLvuytpYvxjdvmTbIrF07rpTSU33WbNHHoxfWJrrL+RfDsScybIseGsZm
	 WgWDgEHQDYyVFslnAJevp3EmC6H+Kze2SgM54ANLgGJUwfzI43cWQ6EIVakA0L6NKc
	 waat0+0k4Ublme+uiBdisIaU4dP5AGo+BYibkTTiEYdBXkuZ0l6HBKE+QddFocMdLx
	 n2N5xWW5ida1w==
Message-ID: <sashiko-outbox-285109@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] USB: iowarrior: fix hang on disconnect with a blocked
 reader
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhenwen Liang" <zhenwenliang@google.com>, linux-usb@vger.kernel.org
In-Reply-To: <20261222222753.3523054-1-zhenwenliang@google.com>
References: <20261222222753.3523054-1-zhenwenliang@google.com>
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
Date: Tue, 22 Dec 2026 22:37:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: iowarrior: unmarked data race on dev->present in
  iowarrior_disconnect()
--

commit 46589980e7148d037d1de27743993bf979683f08
Author: Zhenwen Liang <zhenwenliang@google.com>

USB: iowarrior: fix hang on disconnect with a blocked reader

This commit clears dev->present and wakes the read and write wait queues
before acquiring dev->mutex in iowarrior_disconnect(), and unconditionally
kills the interrupt-in URB.

> diff --git a/drivers/usb/misc/iowarrior.c b/drivers/usb/misc/iowarrior.c
> index 53e0e68682b60..9db38eade4b01 100644
> --- a/drivers/usb/misc/iowarrior.c
> +++ b/drivers/usb/misc/iowarrior.c
> @@ -896,19 +896,21 @@ static void iowarrior_disconnect(struct usb_interfa=
ce *interface)
> =20
>  	usb_deregister_dev(interface, &iowarrior_class);
> =20
> -	mutex_lock(&dev->mutex);
> -
> -	/* prevent device read, write and ioctl */
> +	/*
> +	 * Prevent device read, write and ioctl. A blocked reader sleeps with
> +	 * dev->mutex held until a report arrives or the device is gone, so
> +	 * wake it up before taking the mutex.
> +	 */
>  	dev->present =3D 0;
> +	wake_up_interruptible(&dev->read_wait);
> +	wake_up_interruptible(&dev->write_wait);
> +
> +	mutex_lock(&dev->mutex);

[Severity: Low]
Does clearing dev->present before taking dev->mutex introduce an unmarked
data race?

Previously dev->mutex serialized dev->present against iowarrior_read() and
other file operations, which read it with plain accesses.  With the write
moved outside dev->mutex, a disconnect racing with a blocked reader triggers
KCSAN data-race reports and permits load hoisting across repeated checks.

Marking the store with WRITE_ONCE() and the reads of dev->present with
READ_ONCE() would resolve the data race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222222753.3523=
054-1-zhenwenliang@google.com?part=3D1
