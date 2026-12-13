Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797165030;
	b=WwJ2zgnVsYx7bSmEYIcK9Lbkyy79xhK1LO25fUdPjWEd/KaJOlQ1L8RXYjVcp/0yLMht
	 MlX4Tj+pCRvdYxreYZduCcOOYc7IxCh8iPncSEmGpanjTyLXs/djf7GJoR9fbXDp2n9Sw
	 FujU9a4cRQo/EXAbJNUBTvbHfpX1Pi+iNuz4eJ9aVFKxl6BgiVCoyPVXz2fV+aqZTGEKN
	 BCH9pL2cuVaQ6RQ0HEmjkP5ZBQ4Lnt5Gm/WJQa+5520tt5jhMZE4oRZkAUrpPxwBUbpal
	 x7gdgYCzrzmmYWSUGVGwEJsWYo2LhYdqlACjGXV+IdhTw7MDolEaMT+S1wkYvuPV1dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797165030;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GIvYs58sXQ6QMLXby9O4sj9s5HZFL/obYLzJAquVP4E=;
	b=F1WG+ciHZgw9vLZ1DJnvzjk8+G5haFC8q2bAF/nX2YDAOayWPNinH1DOhekFLjz/jie5
	 UcfJaqVGdNOPaFVPHbz3fLvQosIFL9L1oNzQbDtn8bBwlDDLRE2OxhIKcdtskslA1cfLo
	 RK7/JROjopdIxhrNQjYtAzMRUUc5hOL3rynucxm7cDqBJNn/QaYp+Un59xIpCAbZEBP9B
	 qp9kBYujYdZGGkEN95Rs0diB6rKo44CKt9vum+9Q0ui7VxeUd+J7SFauffsfjxbtG+h/7
	 2hSQdHrF8O/TG12OdJqDYm52cOb0mudF02mpPhrTqIkff/vXJSi/RDfka7BZ90LRbcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hiPzp+Ip;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E578606A31D
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 12:30:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hiPzp+Ip
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8C761F00936;
	Sun, 13 Dec 2026 12:30:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797165029;
	bh=GIvYs58sXQ6QMLXby9O4sj9s5HZFL/obYLzJAquVP4E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hiPzp+IparG2Eg9MwuvMWiZM2BYUqJD79Pt6KhWqkGN09HFRuUyEChStFduaB0pKc
	 o0+PZdP0nlIn/hctIkSo0kw+HfvY/bgEJFe0KEttcdVaSeqAlHOuFzH07NqXvZs+Jo
	 lAVSb6hPHCr7cIN7pdEbpLLW/6C0pK9BIiQL6xrQB6BAl3NxuGZP7Pcmt0P0nySoem
	 7w86pGjygMPeW+Jt/h3WmjvfTIqpRfHrFaLSFvCILqw3uWIKM/TvP7MuuOZd9VKRUe
	 A6vKA16L3EP8fCb6xPUVAXMy0ZwCHWHq9pQrKNZbpVkzgKMDx7Xow3o8Em1cdvDDQa
	 buBga3kMGUlfg==
Message-ID: <sashiko-outbox-266767@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] usb: gadget: uvc: look up the string id of an
 extension unit at bind time
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vineet Thakran" <vineet789thakran@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261213121723.416792-3-vineet789thakran@gmail.com>
References: <20261213121723.416792-1-vineet789thakran@gmail.com>
 <20261213121723.416792-3-vineet789thakran@gmail.com>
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
Date: Sun, 13 Dec 2026 12:30:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: gadget: uvc: uvc_function_bind() races with string
  updates on rebind
--

commit 2633e9b7ed34c7fc1b12f89fabc882963358faa7
Author: Vineet Thakran <vineet789thakran@gmail.com>

usb: gadget: uvc: look up the string id of an extension unit at bind time

This commit stores a pointer to the linked gadget_string on a UVC
extension unit instead of caching its string id at link time, and reads
the current string id in uvc_function_bind() under opts->lock.

> diff --git a/drivers/usb/gadget/function/f_uvc.c b/drivers/usb/gadget/fun=
ction/f_uvc.c
> index c7ce2ce1d5db5..76cb5b8040301 100644
> --- a/drivers/usb/gadget/function/f_uvc.c
> +++ b/drivers/usb/gadget/function/f_uvc.c
> @@ -781,9 +781,9 @@ uvc_function_bind(struct usb_configuration *c, struct=
 usb_function *f)
>  	 */
>  	scoped_guard(mutex, &opts->lock) {
>  		list_for_each_entry(xu, &opts->extension_units, list)
> -			if (xu->string_descriptor_index)
> +			if (xu->string)
>  				xu->desc.iExtension =3D
> -					cdev->usb_strings[xu->string_descriptor_index].id;
> +					cdev->usb_strings[xu->string->usb_string.id].id;
>  	}

[Severity: Medium]
Can uvc_function_bind() race on xu->string->usb_string.id when the gadget
driver is rebound?

Commit "usb: gadget: configfs: change the strings of a language under
gi->lock" protects gadget_language_string_drop() with gi->lock.  However,
gadget_dev_desc_UDC_store() releases gi->lock after initial registration
and leaves the driver registered without suppress_bind_attrs set.

If the driver is later rebound through sysfs bind_store(),
gadget_bind_driver() calls configfs_composite_bind() and
uvc_function_bind() without holding gi->lock:

CPU0                                    CPU1
bind_store()
  gadget_bind_driver()
    configfs_composite_bind()
      /* gi->lock not held */           gadget_language_string_drop()
      ...                                 mutex_lock(&gi->lock)
                                          list_del(&other->list)
                                          language->nstrings--
      configfs_attach_gadget_strings()
      ...
      uvc_function_bind()
        scoped_guard(mutex, &opts->lock)
        xu->string->usb_string.id       <-- data race / out-of-bounds
                                          string->usb_string.id =3D i++

Because uvc_function_bind() only holds opts->lock while
gadget_language_string_drop() only holds gi->lock, this causes a data race
on xu->string->usb_string.id and can still read past the end of
cdev->usb_strings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213121723.4167=
92-1-vineet789thakran@gmail.com?part=3D2
