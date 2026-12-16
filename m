Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430404;
	b=uRiTHt/SGUTKnN/0b/Po59f4htW4NPfDi195tDKlzdJMhTi6dMat/lPcW/WnVtDYMz1F
	 NBBguT7JArOZ4CGpBh4+7KmhKshhcVpae26QqK8P3Rt2BSubmGMPWtS/zvYiMywaHVR1H
	 zPvMBzVa2BCY/BeXty3gRanlskBPgUrd6rmfe39f1u8lnMHKc8oxkO+9quuiz4lKlWSa8
	 RX5DN2qzqaOGj9oXU3rGGyAyEHZB8RLLWh+CUvRUKwcdapF+8AGKVrZZzampVuf2nm2U9
	 m4DayxqfpIu1hxojTw9LIrT3t5zRwKqt88/srraz5Z3iayWBp/eEuy65K02HXjMbp4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430404;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=h1N9SKsGvxjBjrSde6UmF0xY7xnrGx65KE8vNuSmaDg=;
	b=zNt5QfecgSUmbvTqvZ9wC9OfrraHiEl2b/pHoeyOkyJYc/AAxIWvezVlgrlG77rKe+Bv
	 0RVDnqweIB1BLETPAieOtMmR27FbqCfpXjH0SNlT/8iE3B5OFdziaTNPU1Mi+gdVc7mXd
	 d/igO4oLsX3/tAckA4SxtWTKSpk4qZWt5qu0MoHn5rI6r3D0LQ+htGpb/wviiD4+ZB2RT
	 vxN0hcKkk5Ny0WnqgEADAJkAiSccbvyySivc4NFVb1u1KNamYEcPm5u4/a3cUqPjtZUn5
	 RbnkCVgUbGdF6uMov+6ciUC0SEbDyofTiNhq5qRv9Np2lfqvHgSYrXI7H/PgNGLf9aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ts0db/wU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FBC3606A31D
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 14:13:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ts0db/wU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A4491F01565;
	Wed, 16 Dec 2026 14:13:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797430404;
	bh=h1N9SKsGvxjBjrSde6UmF0xY7xnrGx65KE8vNuSmaDg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ts0db/wUdy+2yp6ySLDiM9/1KQHtA4z4gooYTbBiPcFc3VyzcItkLLzwoqWHb+csc
	 MNzgtEzeS4L7JAyijERQlTwgEHFXOCrpozvMyLfALzD37jvkvwRozlffVvjdUsfgqS
	 mqJSRBIyqwTfQr3/ECp/ywCDO0bx924yL/iO+u9Ym76y0/rWuUzSYBbNOnHt6myqF+
	 Bhv14FEZosVEpUkOJO/mEQ8nWVmUGstdcWH35BoaqbWKc53Y0xxxvYLNpUu10tTec4
	 xmc16fl9eqEfjYxZt2fEpnX2aKUckc7lGZ70fmxgWHUo26E6wX/gjvkb0HZmtEYGyB
	 WPV5sZrFo2hBg==
Message-ID: <sashiko-outbox-273182@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] usb: gadget: configfs: unbind before dropping
 strings
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haoli Zhang" <26031212468@stu.xidian.edu.cn>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261216135805.479819-2-26031212468@stu.xidian.edu.cn>
References: <20261215094111.20760-1-tkdkei@outlook.jp>
 <20261216135805.479819-1-26031212468@stu.xidian.edu.cn>
 <20261216135805.479819-2-26031212468@stu.xidian.edu.cn>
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
Date: Wed, 16 Dec 2026 14:13:23 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] usb: gadget: configfs: missing Fixes trailer on syzbot UAF
  bug-fix commit
- [Low] usb: gadget: configfs: redundant _set flags block live updates
  to unset strings
--

commit ed662741379030d9f3d68d60c1c7bd3af81865f8
Author: Haoli Zhang <26031212468@stu.xidian.edu.cn>

> usb: gadget: configfs: unbind before dropping strings
>
> usb_gstrings_attach() copies the string tables but keeps pointers to stri=
ng
> data owned by configfs. Removing a language or configuration string group
> while the gadget is bound can therefore leave a later USB string-descript=
or
> request reading freed memory.
>
> Keep device and configuration string data in fixed-size storage so an
> attribute update does not replace a pointer retained by an attached string
> table. Serialize in-place updates with USB setup, and reset cached string
> pointers and assigned descriptor IDs during bind cleanup.
>
> The gadget bind callback can run during dynamic UDC reprobe without holdi=
ng
> gi->lock. Protect the configuration, language, string, and function lists
> with bind_lock so bind callbacks cannot race with configfs list updates.
> Track active binding separately from udc_name, preserving automatic
> rebinding after dynamic UDC removal. Unregister an actively bound gadget
> before removing bind-visible entries, and unregister any remaining driver
> before gadget_info is released.
>
> Reported-by: syzbot+87802e8946bb3ca6c325@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D87802e8946bb3ca6c325
> Co-developed-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
> Signed-off-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Haoli Zhang <26031212468@stu.xidian.edu.cn>

[Severity: Low]
This fixes a syzbot-reported use-after-free in configfs string removal.
Should it include Fixes tags for the introducing commits?

  Fixes: 88af8bbe4ef7 ("usb: gadget: the start of the configfs interface")
  Fixes: 15a7cf8caabe ("usb: gadget: configfs: Support arbitrary string des=
criptors")

> diff --git a/drivers/usb/gadget/configfs.c b/drivers/usb/gadget/configfs.c
> index cd574a6698e40..65cf1d0b3bc70 100644
> --- a/drivers/usb/gadget/configfs.c
> +++ b/drivers/usb/gadget/configfs.c

[ ... ]

> @@ -1654,11 +1744,14 @@ configfs_attach_gadget_strings(struct gadget_info=
 *gi)
>  		}
> =20
>  		stringtab[USB_GADGET_MANUFACTURER_IDX].id =3D USB_GADGET_MANUFACTURER_=
IDX;
> -		stringtab[USB_GADGET_MANUFACTURER_IDX].s =3D language->manufacturer;
> +		stringtab[USB_GADGET_MANUFACTURER_IDX].s =3D
> +			language->manufacturer_set ? language->manufacturer : NULL;
>  		stringtab[USB_GADGET_PRODUCT_IDX].id =3D USB_GADGET_PRODUCT_IDX;
> -		stringtab[USB_GADGET_PRODUCT_IDX].s =3D language->product;
> +		stringtab[USB_GADGET_PRODUCT_IDX].s =3D
> +			language->product_set ? language->product : NULL;
>  		stringtab[USB_GADGET_SERIAL_IDX].id =3D USB_GADGET_SERIAL_IDX;
> -		stringtab[USB_GADGET_SERIAL_IDX].s =3D language->serialnumber;
> +		stringtab[USB_GADGET_SERIAL_IDX].s =3D
> +			language->serialnumber_set ? language->serialnumber : NULL;
> =20
>  		j =3D USB_GADGET_FIRST_AVAIL_IDX;

[Severity: Low]
Are the *_set flags needed here and for cn->configuration_set in
configfs_composite_bind()?

When org_s->s is NULL, copy_gadget_strings() in composite.c substitutes the
static "" literal.  If a gadget is bound before an attribute is written, a
later write updates the array in place, but USB string-descriptor requests
keep returning "" until rebind, unlike pre-set or custom gadget_string item=
s.

Since the fixed-size arrays are already zero-initialized, passing the buffer
pointers unconditionally gives the same empty string when unset, makes live
updates consistent, and drops the four *_set fields and the s_set parameter.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216135805.4798=
19-1-26031212468@stu.xidian.edu.cn?part=3D1
