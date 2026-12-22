Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797926090;
	b=2NVx/Ux4BJ2P+l79h3k4B4VsJtWQtZ6sEghu0P+ICcZRF7YylFEUvxpu9g0K65hD8sxk
	 Eg5GJbEO0FlDna89uoXopMeU6/XmND+Xxzo+MjTv5CmvZaXr1T5u2+CxA+o/30wNGXTT2
	 ZBsg1YsXcF2pDxbsxCKafTsOPHvBl+aspIGG0Kq1wnQzAFRkgMgkwIJ/JR5JV3BxuGia+
	 QLkOiM53ODVRaqE1miByDZ8tb6EUoXWosUmnxrrwIolTIj7yRXSH6nkSsgn6MC5DXWIur
	 j/8IMrHVOFwP15iI3itLCtYtFK7CbMOnuzZiGP7cvCKfVWln0iZmz0yUKiwH7ndy6Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797926090;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gfrwOcKawfYL1iwih9zU67ftFH+kn6O/8cEGQaAKzj4=;
	b=iHrpen2beyC9qJE9vFKsXPoax71X+k+hUxNDtqI7FR1SPKo+XZc0uyZL5pA1qesOe/WU
	 dniJPW30o9VFfIDY6QBgvF1lvxaZXvqKgcEW8cw98ksacp65SNR7tBalHRuVp9LdjcFU3
	 rvM92N4NYNbiFZWF7F0+kdzgPbX1pigfLwccFboUaj6YCjohGvJeT4Yd3eVUSp1jWpFWC
	 dKJQCJYaDj4G5M0zgRsqGblQ+w+DK6caWAlWWYdyJ7Qzgn4S22mFndmoVWVhHf5TK98+t
	 h04ai/Utdrdk+feczmSZr1MKVWkMVqFK6tjar/3tVXYDv/QTGrBfwCM4wuL+Z2vs4UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m0XdF7SM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3583606A333
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 07:54:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m0XdF7SM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4540C1F000D9;
	Tue, 22 Dec 2026 07:54:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797926090;
	bh=gfrwOcKawfYL1iwih9zU67ftFH+kn6O/8cEGQaAKzj4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m0XdF7SMBSsgtN18oxHHERVThuEj8X582oqkFpeFdXDwr/74rAzDqsgwbQK1+zW30
	 EJVJh87dzd5Vs3P1H/RRy1GDAwUCmRBYiGeFWqyHVMhgpOrKYrSk7PVou7xzxtU6BH
	 DBZ83xGDZx34L9ONkNcQsZ/D5fYKvN+200UcGPg5AVQe4YIJkEt5AyKxAblSrlJUlo
	 3N8CyolRwOEER+0QISPKs6jeZoVxoTZDwrX+HcAWv2klYRaL4YxIRbo5ZF+Adt/roz
	 neJcr4D1d8UkeO6jf5QGKHMz056HTNKmljpBk7O0UXGxgOSlVmBRn2rkdNp0+wCD8M
	 UQsAERbrLHLKg==
Message-ID: <sashiko-outbox-283939@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: f_midi: always set the interface string
 before binding
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jizon S Arakka" <asjizon@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261222074619.175142-1-asjizon@gmail.com>
References: <N> <20261222074619.175142-1-asjizon@gmail.com>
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
Date: Tue, 22 Dec 2026 07:54:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: gadget: f_midi: race on global midi_string_defs in
  f_midi_bind()
--

commit c5b9b620b47f078062aec99aba82c3a869c80f77
Author: Jizon S Arakka <asjizon@gmail.com>

usb: gadget: f_midi: always set the interface string before binding

This commit unconditionally sets midi_string_defs[STRING_FUNC_IDX].s in
f_midi_bind() to opts->interface_string or "MIDI function" before calling
usb_gstrings_attach().

> diff --git a/drivers/usb/gadget/function/f_midi.c b/drivers/usb/gadget/fu=
nction/f_midi.c
> index 28d2e9db2450d..a8810f43192ee 100644
> --- a/drivers/usb/gadget/function/f_midi.c
> +++ b/drivers/usb/gadget/function/f_midi.c
> @@ -885,8 +885,8 @@ static int f_midi_bind(struct usb_configuration *c, s=
truct usb_function *f)
>  		goto fail_register;
> =20
>  	opts =3D container_of(f->fi, struct f_midi_opts, func_inst);
> -	if (opts->interface_string)
> -		midi_string_defs[STRING_FUNC_IDX].s =3D opts->interface_string;
> +	midi_string_defs[STRING_FUNC_IDX].s =3D opts->interface_string ?:
> +					      "MIDI function";
> =20
>  	/* maybe allocate device-global string ID */
>  	us =3D usb_gstrings_attach(c->cdev, midi_strings,

[Severity: Medium]
Can concurrent f_midi_bind() calls still race on the static
midi_string_defs table and cause a use-after-free?

gadget_bind_driver() drops udc_lock before calling driver->bind(), so two
gadgets binding on separate UDCs can run f_midi_bind() at the same time.
usb_gstrings_attach() shallow-copies the string pointer from
midi_string_defs into cdev->gstrings without pinning the owning opts:

CPU0 (Gadget 2)                     CPU1 (Gadget 1)
f_midi_bind()
  midi_string_defs[0].s =3D
    "MIDI function"
                                    f_midi_bind()
                                      midi_string_defs[0].s =3D
                                        opts1->interface_string
  usb_gstrings_attach()
    copies opts1->interface_string
                                    f_midi_free_inst()
                                      kfree(opts1->interface_string)
composite_setup()
  usb_gadget_get_string()
    strlen()  <-- use-after-free

When the host later reads the string descriptor on Gadget 2,
usb_gadget_get_string() reads freed slab memory and can expose heap
contents over USB.

In the reverse ordering, Gadget 2's unconditional write of
"MIDI function" clobbers Gadget 1's custom interface_string before
Gadget 1 calls usb_gstrings_attach().

Building stack-local usb_string and usb_gadget_strings tables inside
f_midi_bind(), as f_midi2_bind() does, would avoid mutating shared static
state altogether.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222074619.1751=
42-1-asjizon@gmail.com?part=3D1
