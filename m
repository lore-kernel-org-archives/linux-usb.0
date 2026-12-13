Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159998;
	b=tTjgql73YuvMF9JoR40SIOdTbqomVlQ/ICLcpY3wAvL6daC3qDD5qKhwy12CeTxXZzem
	 D2TDb0PqNhEMAlbs7YItYy7g83utZD11EWwgXSMCLIEig4wH8K0VFT0ISjFXuzIeZWbnx
	 LRH4zXkvlcrIENc0ylZBJCpV9lvpWWBNHuZ6XzfPcEBJoWV40Z45L9Yi7uLTYZQ9yMgJH
	 CVVtWDAVjIJtGs675GXi7ezZBg/hJCoymfKp34ymoGBgt9v6cAVvPFYuTQuhUCFaYpqfz
	 E7njKaV900dOTheJJPiv8ns5vBh3rPBZxyHJKsRi6cnxUo1i7qLcHSom6lBblTX6qYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159998;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=flCsfGk9C88SE4kvQh0/tgQrBwGRdjZ1etms362BSbs=;
	b=QHzYKMQyOFsbQ7P6ZFSoacC2fuEL79M3l0EhNIbP3BZsip//4zwrLpOj2QJ+k1bG9doc
	 TNBYIpyGtM7BeEd9e4Aa7FxmzcZ4wZUbk8HrZzQwaV/N6bu59nMEE7otEUlQ8/dEjbgx5
	 vb/B7yacfrmKsXSZdn5rhpOkAgfvjj0wS8jaIPtadld3rXc+W0E3gvJiqCHoe3kc1QRw7
	 z/Mcg89C5UxpgBb/jYbKG6ASYQMcfMtCL+jcPZz3/w++opAfFCN1Slodg90jM8I02CCGV
	 KhPVaDrhoyMwweqGdH0XM+tq/sQmfeEsK9oseEAr7BMWSj3+Tmd2Vg9JAtKF1i1g2Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WkMkdPvD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BAA4606A31D
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 11:06:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WkMkdPvD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45E8F1F01562;
	Sun, 13 Dec 2026 11:06:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797159998;
	bh=flCsfGk9C88SE4kvQh0/tgQrBwGRdjZ1etms362BSbs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WkMkdPvDz2qjQ77+IMXkyicVOJaZKO6uv7cC2QszSVQ3kiLsEj/xijTNkqXN8w8Mh
	 aV/zHFuBeSfHf5Fszq2oNxcFaezP/i1t9LW/CWroZuOft6sk58jTcgAEz60nW7/Acg
	 yF9hq3qH74Ri3kbF2PS+CX7kCgVzhGswS6LdXG9pPaykU8UxIR+89vDQTUOnbkVoI0
	 9wWBAnKWXVJvRO1xwZy2K5fA21ly2/K7bUK2QbDR9VejSZ8YBPidIMCuEvzofT6ldM
	 PxcFMVrnV3tjj3QqoY+WLmuAajaadR8xeIGhWC6RQ8aMNX7qH1GPjZRONYR6fs0+hs
	 S+4tRKM73RwWA==
Message-ID: <sashiko-outbox-266662@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] usb: gadget: uvc: look up the string id of an
 extension unit at bind time
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vineet Thakran" <vineet789thakran@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261213105353.239790-2-vineet789thakran@gmail.com>
References: <20261213105353.239790-1-vineet789thakran@gmail.com>
 <20261213105353.239790-2-vineet789thakran@gmail.com>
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
Date: Sun, 13 Dec 2026 11:06:37 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: gadget: uvc: unlocked xu->string write in
  uvcg_extension_allow_link()
- [Medium] usb: gadget: uvc: racy cdev->usb_strings lookup in
  uvc_function_bind()
--

commit bf10060aa09e5aa6a7990ee2e96b1841723a3440
Author: Vineet Thakran <vineet789thakran@gmail.com>

usb: gadget: uvc: look up the string id of an extension unit at bind time

This patch replaces the cached string descriptor index in struct
uvcg_extension with a pointer to the linked struct gadget_string so that
uvc_function_bind() reads the current usb_string.id at bind time.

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
Can reading xu->string->usb_string.id here race with concurrent configfs
string changes and index cdev->usb_strings out of bounds?

uvc_function_bind() runs under gi->lock and opts->lock without the
configfs su_mutex, while gadget_language_string_make() and
gadget_language_string_drop() mutate string->usb_string.id under
su_mutex without acquiring gi->lock or opts->lock:

CPU0                                CPU1
gadget_dev_desc_UDC_store()
  mutex_lock(&gi->lock)
  configfs_composite_bind()
    configfs_attach_gadget_strings()
      /* snapshots N strings */
                                    gadget_language_string_make()
                                      string->usb_string.id =3D nstrings++
                                    uvcg_extension_allow_link()
                                      xu->string =3D string
    ...
    uvc_function_bind()
      cdev->usb_strings[id].id      <-- slab out-of-bounds read

A concurrent gadget_language_string_drop() also races directly on
xu->string->usb_string.id and can renumber it after cdev->usb_strings is
snapshotted, causing uvc_function_bind() to pick the wrong string.

If gi->string_list was empty when configfs_composite_bind() ran,
cdev->usb_strings is NULL (or dangling after composite_dev_cleanup()),
so linking a new string before uvc_function_bind() causes a NULL pointer
dereference or use-after-free.

Similarly, if gadget_language_string_drop() decrements language->nstrings
before configfs_attach_gadget_strings() reads it and before renumbering,
uvc_function_bind() can read the uninitialized id of the
kmalloc()-allocated sentinel entry into xu->desc.iExtension.

> diff --git a/drivers/usb/gadget/function/uvc_configfs.c b/drivers/usb/gad=
get/function/uvc_configfs.c
> index 8a54a227a770a..131981bdd624d 100644
> --- a/drivers/usb/gadget/function/uvc_configfs.c
> +++ b/drivers/usb/gadget/function/uvc_configfs.c
> @@ -1125,7 +1125,7 @@ static int uvcg_extension_allow_link(struct config_=
item *src, struct config_item
>  	}
> =20
>  	string =3D to_gadget_string(tgt);
> -	xu->string_descriptor_index =3D string->usb_string.id;
> +	xu->string =3D string;
> =20
>  put_strings:
>  	config_item_put(strings);

[Severity: Medium]
Should xu->string be written under opts->lock here?

uvcg_extension_allow_link() holds only su_mutex, while
uvc_function_bind() checks and dereferences xu->string under opts->lock
without su_mutex.  Now that xu->string is a pointer, this data race can
cause a torn pointer read or reload between the NULL check and dereference.

Acquiring opts->lock after su_mutex, as uvcg_extension_drop_link()
already does, would serialize this write with uvc_function_bind().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213105353.2397=
90-1-vineet789thakran@gmail.com?part=3D1
