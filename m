Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159886;
	b=dIHbL0Kr4fcyqYre4sTOXWxsko9I4FqLcSELb2BMmEg232T0WPLG20/51YWC04DjojqU
	 JJcCKEAWZIg0safOhUsmM5d5am7yy2TbRk6AYTSIJJOQUu4M1gmLur/jFZhWTDhX2vLbI
	 J1YbviXKB46kZo6gnO8ODYELRrKDWVLA2EN0qpFz+aMYd3JGT3d1AJpg0c6o/lMggDSRJ
	 jrGrHsNoqgevzJTtrWLkK98Q9hZI10fCpaRAl9KvPoz2CYKTy8JuueUh0XwzEfU7CWKBy
	 i2620wNy0knfHOELV+7SvObwKTwfkt2HYS5yc678HTPjFfHR8m4rRtVU+1f8nTGpxOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159886;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3OZpsIY6tUOBBeA8JzHN4ldTn5GefQxtKs5yWKvFlvw=;
	b=boE07S+V7Z66eXbUQ1zL+5f6HAX25k4gnugNhRWE3BEZwKF+zfFQD9GW5r20xc7cYC/e
	 Ojav4lkmIGO5JO2eoT1GwFLQsn6zIUtf5nwIkg7+kni8HICiNoTbYkA9ow7NItK7zhVQg
	 UL/E3kRclCO0QZ161S2jOui9cTlQhGWQLa/IN9GDq8hq4bKRTwKWPuKMASUEwMJil22jm
	 /5Rq8g/rXgDj7/xCPN5jQ/y6z+RNc1NSvDAgdJs2RYNpLNhZ3TytbBQYB0AvZvTaesd8Z
	 YaDH4DBwQlmc7awQRrUi5rDWSF4YPnwaFgjbhpVttv/P10NTAeCYMaUXV9kBi5a9xkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bq17I8GF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00AD2606A31D
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 11:04:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bq17I8GF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 725701F00936;
	Sun, 13 Dec 2026 11:04:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797159885;
	bh=3OZpsIY6tUOBBeA8JzHN4ldTn5GefQxtKs5yWKvFlvw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bq17I8GF8H2qrosAKUxjIVx6kZPQwvr5KtHFOW40+2RTdWBM1z17hHM3AqOOw/TC6
	 WSPzIH4DcJuc/T9vvJkdEhBPZc+sfoAZDrffcmzb6Q7VxjmMG0HT8oKxTJI3YsMeWm
	 p7LrxvQpfLPY91mF8VdP1hNxV/KrRsEdPea8V6c++org9EZD65pu10N+L01Pfc1t1G
	 TxVKYKrVXG/vvn2aYIinziH2KXg3qUCD4joHUPoL0Pf7ywxe41CvkRkG9q8qp3EGNw
	 eNeEdm8PnAnjgLH/xFAMeaXLiFYEhAVlIWrxC2He8D/C1V41nZ/HP7/VdHKKBdTWfn
	 rj2k4iaRZls+Q==
Message-ID: <sashiko-outbox-266660@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: misc: usbio: check the control reply length
 against the received data
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vineet Thakran" <vineet789thakran@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261213105427.240866-1-vineet789thakran@gmail.com>
References: <20261213105427.240866-1-vineet789thakran@gmail.com>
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
Date: Sun, 13 Dec 2026 11:04:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: usbio: signed promotion bypasses length checks in
  usbio_ctrl_msg()
--

commit 1efaa99ffa87ff4e044776bdd56861827712bff3
Author: Vineet Thakran <vineet789thakran@gmail.com>

usb: misc: usbio: check the control reply length against the received data

This commit adds a check in usbio_ctrl_msg() to ensure the payload length
reported in a control IN reply header does not exceed the number of bytes
actually received.

> diff --git a/drivers/usb/misc/usbio.c b/drivers/usb/misc/usbio.c
> index 7b5f8669aee35..53f7a7939a577 100644
> --- a/drivers/usb/misc/usbio.c
> +++ b/drivers/usb/misc/usbio.c
> @@ -202,6 +202,10 @@ static int usbio_ctrl_msg(struct usbio_device *usbio=
, u8 type, u8 cmd,
>  	if (ibuf_len < cpkt->len)
>  		return -ENOSPC;
> =20
> +	/* The device must not claim more payload than it actually sent. */
> +	if (cpkt->len > ret - sizeof(*cpkt))
> +		return -EPROTO;
> +
>  	memcpy(ibuf, cpkt->data, cpkt->len);
> =20
>  	return cpkt->len;

[Severity: Medium]
Can a negative return value from usb_control_msg() bypass this payload
length check?

Earlier in usbio_ctrl_msg(), ret is a signed int compared against
unsigned size_t:

drivers/usb/misc/usbio.c:usbio_ctrl_msg() {
    ...
	if (ret < sizeof(*cpkt)) {
		dev_err(usbio->dev, "USB control in failed: %d\n", ret);
		return (ret < 0) ? ret : -EPROTO;
	}
    ...
}

Because ret is promoted to size_t, any negative errno makes this
comparison false and falls through.  At the new check, ret - sizeof(*cpkt)
similarly promotes negative ret to size_t and wraps near SIZE_MAX, so
cpkt->len > ret - sizeof(*cpkt) is always false.

If a failing control IN transfer (such as -EOVERFLOW) already DMA-wrote a
matching response header into ctrlbuf, usbio_ctrl_msg() skips both guards,
copies stale or corrupted bytes into ibuf, and returns cpkt->len as
success; otherwise the negative errno is misreported as -EPROTO.

Checking ret < (int)sizeof(*cpkt) in the earlier guard would restore
negative errno propagation and ensure ret >=3D sizeof(*cpkt) here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213105427.2408=
66-1-vineet789thakran@gmail.com?part=3D1
