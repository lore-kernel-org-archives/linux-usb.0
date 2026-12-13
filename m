Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797165024;
	b=iHVokuN5772O3k5T7EcBT/xOM97F6HnXHlriU+D2YOAitDvEF12m4zn1uMTpV/2dBzL6
	 SOGYagw0oPczc/nS9vJBHrv+sJgK7ZZirbL9rqC4WyiSF82TqcyI03Qx9MO9DgmmyUEoy
	 8/9Z6tOogbpV5fUpfk520OMI/1UrdYj4JokdecBqL/WjUIuVHVnlyEXc9TDYxnC7cp4/Q
	 IGAhWQRFxFjpDbldotUwEuiTyRo4VLJZOtYy9ArfSthp+G/5SARhdPeh5HDJVwclE4zGT
	 ilkA9NWGnUo7hwCemnhwL4DlI/rpt2ZVcK2z3KaVg9PGM7CNAzmsPosC0KM+qmQrTZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797165024;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2rtGssneSOWR5o8Hp8C2Y1Wb/zyWgwT8P1LqOwPUKoE=;
	b=BqplOxvEjLzwX7Hms/4ZPojWS9BDlozb7KhJ7n/KsVIMB3Adbaf8GJsyO4RwSAwFTwYZ
	 yp+SJymE41+ww5bXJcSMMr+AZc5u+iEcE2q0ndUHG1BapvWJfdjLSG1HRAkSN2Xp4favw
	 FUU7X4VUSZV2ZFEQ6cVqqZBqNpqUw9lfMadWoQAxMN9xBK9Oi+SCuyV5q3KYbEXW9uPAe
	 xYPfbYYctG1aqh3S/FSLuvUuT7xEHMQWFsgVjAqQtN4g+N081JQlxvUxMiU5N5nAPPhDy
	 EbQfY7WdOMpUx1It6cT9enLBsx6P/KIT+wcGlR3+Ni9kCwfpnkkDvtuy5e5Q/gV7SfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fMbRFfOI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3551606A31D
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 12:30:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fMbRFfOI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CAAD1F00936;
	Sun, 13 Dec 2026 12:30:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797165024;
	bh=2rtGssneSOWR5o8Hp8C2Y1Wb/zyWgwT8P1LqOwPUKoE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fMbRFfOIjTgeilXK4FPYEKPFkTqIWUc5fgLMvSR9junUt/HRcSllEHJkTAqW5gXzC
	 jPiQ0N8Uz33WxfGN1sgAUbCDPlUu5IGnTx07Cqlk4JeDIdLVsE5EKKpjmLnh7vg8Jn
	 aKzeaOcFYrZRbQeWZBRlzDhPfT56fROBV4uPWcWhJYZcg026Ncc2oikZkkWbOP+Lm4
	 RXVF/Hp9W8RYvhTMmcI7HEACoMTrXr7Uh2wCgRy2zg2fn+2vZzsk6RD51F4kIkRDxz
	 WqLvDJLSapDDPa4bCiH4w5hOKHdhe4fhvHSshsOO33GYGbFVwCQmR3sW98+M9nB9Fm
	 mECjxlh4GOlSg==
Message-ID: <sashiko-outbox-266766@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] usb: gadget: uvc: look up the string ids of the
 function at bind time
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vineet Thakran" <vineet789thakran@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261213121723.416792-4-vineet789thakran@gmail.com>
References: <20261213121723.416792-1-vineet789thakran@gmail.com>
 <20261213121723.416792-4-vineet789thakran@gmail.com>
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
Date: Sun, 13 Dec 2026 12:30:23 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: gadget: uvc: allow_link() TOCTOU race breaks
  cdev->usb_strings in bind
- [Medium] usb: gadget: uvc: race reading usb_string.id in
  uvc_function_bind() on rebind
--

commit 085ada7de6f8e0dd5f0a166fa3319af19e09e7d9
Author: Vineet Thakran <vineet789thakran@gmail.com>

usb: gadget: uvc: look up the string ids of the function at bind time

This commit replaces the cached string descriptor indexes in struct
f_uvc_opts with pointers to the linked gadget_string objects, and
resolves their current ids under opts->lock in uvc_function_bind().

> diff --git a/drivers/usb/gadget/function/f_uvc.c b/drivers/usb/gadget/fun=
ction/f_uvc.c
> index 76cb5b8040301..386e030e1e0ce 100644
> --- a/drivers/usb/gadget/function/f_uvc.c
> +++ b/drivers/usb/gadget/function/f_uvc.c
> @@ -798,14 +798,19 @@ uvc_function_bind(struct usb_configuration *c, stru=
ct usb_function *f)
>  		goto error;
>  	}
> =20
> -	uvc_iad.iFunction =3D opts->iad_index ? cdev->usb_strings[opts->iad_ind=
ex].id :
> -			    us[UVC_STRING_CONTROL_IDX].id;
> -	uvc_streaming_intf_alt0.iInterface =3D opts->vs0_index ?
> -					     cdev->usb_strings[opts->vs0_index].id :
> -					     us[UVC_STRING_STREAMING_IDX].id;
> -	uvc_streaming_intf_alt1.iInterface =3D opts->vs1_index ?
> -					     cdev->usb_strings[opts->vs1_index].id :
> -					     us[UVC_STRING_STREAMING_IDX].id;
> +	scoped_guard(mutex, &opts->lock) {
> +		uvc_iad.iFunction =3D opts->iad_string ?
> +				    cdev->usb_strings[opts->iad_string->usb_string.id].id :
> +				    us[UVC_STRING_CONTROL_IDX].id;
> +		uvc_streaming_intf_alt0.iInterface =3D
> +			opts->vs0_string ?
> +			cdev->usb_strings[opts->vs0_string->usb_string.id].id :
> +			us[UVC_STRING_STREAMING_IDX].id;
> +		uvc_streaming_intf_alt1.iInterface =3D
> +			opts->vs1_string ?
> +			cdev->usb_strings[opts->vs1_string->usb_string.id].id :
> +			us[UVC_STRING_STREAMING_IDX].id;
> +	}

[Severity: Medium]
Can uvc_function_bind() still race with gadget_language_string_drop() on
string->usb_string.id when a gadget is rebound without gi->lock?

gadget_dev_desc_UDC_store() releases gi->lock after
usb_gadget_register_driver() returns.  On a UDC hot-replug or a sysfs
unbind and bind, gadget_bind_driver() calls configfs_composite_bind() ->
uvc_function_bind() without holding gi->lock, while
gadget_language_string_drop() only holds gi->lock when updating
language->nstrings and renumbering strings:

CPU0                              CPU1
                                  gadget_language_string_drop()
                                    mutex_lock(&gi->lock)
                                    list_del(&other->list)
                                    language->nstrings--
gadget_bind_driver()
  configfs_composite_bind()
    configfs_attach_gadget_strings()
      /* allocates nstrings entries */
    ...
    uvc_function_bind()
      cdev->usb_strings[id].id  <-- uninitialized or out-of-bounds read
                                    /* renumbers usb_string.id */
                                    mutex_unlock(&gi->lock)

Because cdev->usb_strings is sized for the decremented nstrings while
uvc_function_bind() reads the pre-renumbering id, it can read the
uninitialized terminator entry or past the end of the allocation.

[ ... ]

> diff --git a/drivers/usb/gadget/function/uvc_configfs.c b/drivers/usb/gad=
get/function/uvc_configfs.c
> index 6e12be2450a93..a6d098b55e66c 100644
> --- a/drivers/usb/gadget/function/uvc_configfs.c
> +++ b/drivers/usb/gadget/function/uvc_configfs.c
> @@ -3505,11 +3505,11 @@ static int uvc_func_allow_link(struct config_item=
 *src, struct config_item *tgt)
>  	mutex_lock(&opts->lock);
> =20
>  	if (!strcmp(tgt->ci_name, "iad_desc"))
> -		opts->iad_index =3D string->usb_string.id;
> +		opts->iad_string =3D string;
>  	else if (!strcmp(tgt->ci_name, "vs0_desc"))
> -		opts->vs0_index =3D string->usb_string.id;
> +		opts->vs0_string =3D string;
>  	else if (!strcmp(tgt->ci_name, "vs1_desc"))
> -		opts->vs1_index =3D string->usb_string.id;
> +		opts->vs1_string =3D string;
>  	else
>  		ret =3D -EINVAL;

[Severity: Medium]
Does publishing opts->iad_string here leave a window where the target
string can still be removed before bind uses it?

In configfs_symlink(), allow_link() returns before create_link()
increments target_sd->s_links, and drop_link() only runs after
create_link() fails.  In that window, a concurrent rmdir of
strings/<langid>/<desc> sees s_links =3D=3D 0 and runs
gadget_language_string_drop(), leaving the dropped string's
usb_string.id stale:

CPU0 (symlink)           CPU1 (rmdir)             CPU2 (bind)
configfs_symlink()
  uvc_func_allow_link()
    opts->iad_string =3D s
                         configfs_rmdir()
                           /* s_links =3D=3D 0 */
                           gadget_language_string_drop()
                             list_del(&s->list)
                             language->nstrings--
                                                  configfs_composite_bind()
                                                    uvc_function_bind()
                                                      cdev->usb_strings[id]
                                                        <-- out-of-bounds
  create_link() -> -ENOENT
  uvc_func_drop_link()
    opts->iad_string =3D NULL

This lets uvc_function_bind() read an uninitialized terminator entry or
out of bounds past cdev->usb_strings.  If the now-empty strings/<langid>
directory is also removed before bind, configfs_composite_bind() skips
assigning cdev->usb_strings, causing a NULL pointer dereference on first
bind or a use-after-free on rebind after composite_dev_cleanup() frees
cdev->gstrings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213121723.4167=
92-1-vineet789thakran@gmail.com?part=3D3
