Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747317;
	b=csYFV0hGW09K4u3I/wkLn4R1qQ5LBYMMnIW36n99pBu97b7Tx3/QAbIXRyY911jGBaRO
	 m0fBSKbNkNRYbRBoye+kYJLSpBsr+ksaVBtjDwMW9Zp4Fd+KbZ37y+vTytoTg1kjNcUQ5
	 3W4F9nlYWSG5P/3+lpXPeYx6aOh9DAmmPlQdq5sjPV4Xe8NdH6aIqKHqHyYkrHKHJ6Gzz
	 mKijRgtLwakiojR0rqP+Wtf3rUSR4WpbIafA9K1WoYEIrfdGR67VDlLgfC88xOr7q2/Sv
	 18TzJgb1rH7NzOcnrDaYeg/37T+t58DcG40DeErl7LgsxC3c4QzikUohQEismisFV3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747317;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YDi+lpuPTWjwpl2UoGG74fuwgaZZwbWQe5u6B2dT03w=;
	b=VPb5wQ7q3JBBLRduzh4oIJJJT0510fvKUqb/2JryH2lUNawLjzKBroPcTghqaWm51uzj
	 27se8lcAyr8ChLi1ko5OhJL22zn7oVEvI28ng7KR3mSlY1saLaT8sJKeFyCSnL9xf2IKF
	 qITHR7BbvKg8h4bosyiMfXnf+q1cqtqnuJGpVd9smDhc5JphS94Ja6iTSqf+aebvBiiOl
	 AkPyMB0brjKw1xslyWRQIGfI1oc/ahAito1XVO54z2Xa5oUM1/+SvRW8Zbz34oepe9zgQ
	 r6sKGtaF3rUvefbptOq7JxtGrOaXUZhEaaJnw2IG0n2iM9eUUpQD0BOqbXp8GUHZcIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oWwmar4x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19EAE606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 16:28:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oWwmar4x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A13DC1F0092B;
	Tue,  8 Dec 2026 16:28:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747316;
	bh=YDi+lpuPTWjwpl2UoGG74fuwgaZZwbWQe5u6B2dT03w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oWwmar4xAoVjENKaDcSdl2iDD8UqRkq65nUHPCNFN8GiIp5wnueOkwyxxYD5aEpF1
	 Xq6YX5kjCwizVn8tnBFLAwN2zkhiO64mfA464gs6ZLaiUs4JvbDW61cfTzgYc4/uOi
	 TSWjHF/KT6WcCcdlHCe1feInEvf8hkwZvWKPRn1QjTkObbh1YT0pSvaS+mxSYypIEX
	 o7hWbey8NqZzPPjiHERN1OUSfX6fBgNQkDYD9Cz54Ka4Fy7t/qD8pRiPSVrHwZF5zB
	 QHYzMrLCHjur96Dd58G9tQioaUQoWN1hos2f+0BLH5PyKtB2fqOW8zH8Az68S0fNPm
	 QwPjNmJPjiagg==
Message-ID: <sashiko-outbox-257026@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/5] USB: core: add helpers to kill and poison
 several urbs at once
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mateusz Sikora" <ms1qaz@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261208160626.17200-2-ms1qaz@gmail.com>
References: <20261208160626.17200-1-ms1qaz@gmail.com>
 <20261208160626.17200-2-ms1qaz@gmail.com>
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
Date: Tue, 08 Dec 2026 16:28:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: core: usb_stop_urbs() redundantly calls usb_kill_urb() in
  wait loop
--

commit 63ffa6db157f4b39d70876736ffc2aecc2df65d8
Author: Mateusz Sikora <ms1qaz@gmail.com>

USB: core: add helpers to kill and poison several urbs at once

This commit adds usb_kill_urbs() and usb_poison_urbs() to block and unlink
an array of URBs before waiting for any of them to complete.

> diff --git a/drivers/usb/core/urb.c b/drivers/usb/core/urb.c
> index ae0d61b5081f4..5cb31a7bd73e4 100644
> --- a/drivers/usb/core/urb.c
> +++ b/drivers/usb/core/urb.c
> @@ -806,6 +806,79 @@ void usb_block_urb(struct urb *urb)
>  }
>  EXPORT_SYMBOL_GPL(usb_block_urb);
> =20
> +static void usb_stop_urbs(struct urb **urbs, unsigned int count, bool po=
ison)
> +{
> +	unsigned int i;
> +
> +	might_sleep();
> +
> +	for (i =3D 0; i < count; i++)
> +		usb_block_urb(urbs[i]);
> +	/*
> +	 * Order the writes of urb->reject above before the reads of
> +	 * urb->use_count below, as in usb_kill_urb().
> +	 */
> +	smp_mb__after_atomic();
> +
> +	for (i =3D 0; i < count; i++) {
> +		struct urb *urb =3D urbs[i];
> +
> +		if (urb && urb->dev && urb->ep)
> +			usb_hcd_unlink_urb(urb, -ENOENT);
> +	}
> +
> +	for (i =3D 0; i < count; i++)
> +		usb_kill_urb(urbs[i]);

[Severity: Low]
Does calling usb_kill_urb() here repeat the blocking, memory barrier, and
usb_hcd_unlink_urb() work already done by the first two loops?

For every still-in-flight URB, the second usb_hcd_unlink_urb() acquires
hcd_urb_unlink_lock with IRQs disabled and re-enters urb_dequeue() under
the HCD spinlock, where usb_hcd_check_unlink_urb() scans urb->ep->urb_list
only to return -EBUSY (and triggers duplicate dequeue tracepoints).

Since all URBs are already blocked and unlinked, could this loop wait
directly with wait_event(usb_kill_urb_queue, atomic_read(&urb->use_count)
=3D=3D 0) for each URB with non-NULL urb->dev and urb->ep?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208160626.1720=
0-1-ms1qaz@gmail.com?part=3D1
