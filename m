Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331725;
	b=fr/NKlg7mEL2X62wxqu7UgjWp47Xu/poi1SU9vVs/Bv8aKJzkj/NlDY8NBkiHY96YT/3
	 wn6fxksP8MaAz8UeDw6YGwY4XTxu483Di1JW5Wr0zaosYo9uYyZgCReMtE0c3AKLHEjJN
	 iJyTl2O3V3FfRPqvroTVke2pqK5edVDSL2RjSI34pR2A0ZCd9prnN3NdcwbhrWjvDEcQu
	 Qenrms7WQPZZoKT/Ss8S3MVSBTi5T50W+UCgH0O6YngWltElZUR+GaTFn5ikKk+2C+XY1
	 L/EKXvE8CGmu91pFAuN6g9WaZXfqSnrcZ2GLxQMpKuqJdUzZBj7CX57YWX9utSkbFbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331725;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vc/SKUS2cAsDTIVTjOwyE9uh1IfbAHNjodPfIBSkfcw=;
	b=kGQQHj+OhNodYiRWY8lEBqnE3qNJ3luol6yPVmJRzhZDgVlDqO1j3MomiNvzVT43PJ0a
	 lDjFt1cQw+gsHq3u8lvzzALCBiIAeCJkF0PfaFTYoKWFMXc6jHoZFiwjSEV6mNe6J268y
	 sBLAIHtn4wZohh29HUsCaS5X50slOc1agHLSUo+NVv0c3HDiaNfqOXkf0nhLqHVXuXIJt
	 VuZdhYNdbJMDXNTEz27xzBgeEV7/a8gxSWfX5xockjWEybFurE3p8m/7pBHiz1KlqQg0d
	 +DyVOW5oDVNv9V5cXj7IwLNlVvZNo4Wyr449MR6oj1zVsCdHRh39xRn+CVEoRW9w4FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BnmOPAB4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E249606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 10:48:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BnmOPAB4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37DBF1F01564;
	Tue, 15 Dec 2026 10:48:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797331725;
	bh=vc/SKUS2cAsDTIVTjOwyE9uh1IfbAHNjodPfIBSkfcw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BnmOPAB4VdOFuLPd3eg0mexowXAsxPmTGjlZshHYep3pgToElfFdCfKOFKFJOxd6o
	 cMfkR1dH+ox/EEVsFqxjJETYsSQOY0Db0npSGZU2KZuoSTsCLwdzwIM/V90cXBiXId
	 vqAJhoR2fXhIa1XfYX0ctcrox1ftYC4TMbotrORhatFoYnOkCdaZX60/JvDPMiEIr7
	 Asf96905e3yEFih0sb4+6/cMPUEt9bqLHCai2EzAu6q+h7hNevVVZCb5vfvw8tiM+2
	 QEVEvgSll9tX9meoS3skteDbUD9cg4u1vHeTlQw5wtN3bdn3Q087MDA+qDDMK+kjbp
	 lQcUoYk3WgUlQ==
Message-ID: <sashiko-outbox-270423@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: f_hid: reject a report_length of zero
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mingbing Zhai" <zhaimingbing@cmss.chinamobile.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261215103925.1323-1-zhaimingbing@cmss.chinamobile.com>
References: <20261215103925.1323-1-zhaimingbing@cmss.chinamobile.com>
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
Date: Tue, 15 Dec 2026 10:48:44 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] usb: gadget: f_hid: zero report_length bypasses store via
  default and g_hid
- [Medium] usb: gadget: f_hid: report_length allows multiples of 2048
  and invalid sizes
- [Low] usb: gadget: f_hid: open-coded report_length duplicates
  F_HID_OPT() macro
- [Low] usb: gadget: f_hid: commit message misquotes usb_ep_enable()
  warning and hook
--

commit 9cff7e65d8a65dd606573a035e71375ff7d327f9
Author: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>

usb: gadget: f_hid: reject a report_length of zero

This commit replaces the F_HID_OPT() macro invocation for report_length
with open-coded configfs show and store helpers that reject a value of 0
with -EINVAL.

> F_HID_OPT(report_length, 16, 65535) only range-checks the upper bound,
> so a report_length of 0 can be written through configfs.  hidg_bind()
> then programs that zero into wMaxPacketSize of every endpoint
> descriptor, and usb_ep_enable() warns about the bad maxpacket when the
> function is bound to a UDC:
>
>   usb_ep_enable: ep1in: bad maxpacket!

[Severity: Low]
Is this warning message and call site accurate?  usb_ep_enable() in
drivers/usb/gadget/udc/core.c emits "%s: ep%d (%s) has maxpacket 0"
rather than "bad maxpacket!", and it is called from hidg_set_alt() when
the host activates the interface rather than during UDC bind.

> diff --git a/drivers/usb/gadget/function/f_hid.c b/drivers/usb/gadget/fun=
ction/f_hid.c
> index 428635e580bb7..2fdee3cfeb086 100644
> --- a/drivers/usb/gadget/function/f_hid.c
> +++ b/drivers/usb/gadget/function/f_hid.c
> @@ -1407,7 +1407,50 @@ CONFIGFS_ATTR(f_hid_opts_, name)
>  F_HID_OPT(subclass, 8, 255);
>  F_HID_OPT(protocol, 8, 255);
>  F_HID_OPT(no_out_endpoint, 8, 1);
> -F_HID_OPT(report_length, 16, 65535);
> +static ssize_t f_hid_opts_report_length_show(struct config_item *item,
> +		char *page)
> +{

[Severity: Low]
Could F_HID_OPT() be extended to take a minimum bound (for example,
F_HID_OPT(name, prec, min, max)) instead of open-coding these helpers?
Unlike interval, report_length has no extra side effects beyond range
checking, so this duplicates the F_HID_OPT() boilerplate right above it.

[ ... ]

> +	ret =3D kstrtou16(page, 0, &num);
> +	if (ret)
> +		goto end;
> +
> +	if (num < 1) {
> +		ret =3D -EINVAL;
> +		goto end;
> +	}

[Severity: Medium]
Can a zero report_length still reach usb_ep_enable() without going through
this store function?

hidg_alloc_inst() zero-allocates f_hid_opts without a default
report_length, so binding a configfs HID function without writing
report_length leaves it at 0 (reading back 0 while rejecting writes of 0).
Legacy g_hid also copies report_length from platform data in hid_bind().

In both cases hidg_bind() writes 0 into wMaxPacketSize, so hidg_set_alt()
-> usb_ep_enable() still triggers WARN_ONCE("... has maxpacket 0") and
fails with -EINVAL.  Validating report_length in hidg_bind() (or
hidg_alloc()) would cover all paths.

> +
> +	opts->report_length =3D num;

[Severity: Medium]
Does checking only num < 1 still allow non-zero report_length values that
trigger the same maxpacket 0 warning or corrupt wMaxPacketSize?

hidg_bind() copies hidg->report_length verbatim into wMaxPacketSize, which
usb_endpoint_maxp() masks with USB_ENDPOINT_MAXP_MASK (bits 10:0).  Any
multiple of 2048 passes num < 1 here yet yields maxpacket 0 in
usb_ep_enable(), hitting the same WARN_ONCE and -EINVAL.

Values above USB interrupt limits (64 bytes FS, 1024 bytes HS/SS) also
leak into bits 15:11 of wMaxPacketSize, programming invalid High-Speed
mult values in config_ep_by_speed_and_alt() and exceeding SuperSpeed
wBytesPerInterval; upper-bounding or per-speed clamping would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215103925.1323=
-1-zhaimingbing@cmss.chinamobile.com?part=3D1
