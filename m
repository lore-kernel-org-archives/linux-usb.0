Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159993;
	b=CfyLd3e7SSVuvo7dp1B+321Z2425WUcB9itkBTLjURxUZF5BbCO2hQN4W/xLJhUyZf9P
	 huuGsZ4YSQ28zxtWuy3SYx51MOle928bR4UR6C9bxEhuMNCNVH9zjiVaSB1pcnUkn6vGW
	 eTXKNHaLfdTAUwChtlEdrqDykY72YHKg0wPvHXsVMEL3oJn5ikUzgYEfVD63HRgBRpA7V
	 vArLeUuDf2o4hF5k2QndbctARHiIZi66GEzXg+nU6XadnFxyZm2Ol3KeKcrH5yTTbL2Td
	 g/vAO4xWbkDLq8ziCvriQ4ohdS1/qoGRjjOsLWty7OGJUX/xxQHGg5j1FTQ9y6S6nsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159993;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=x7+m0cKwoDHHofi8jI7CkGCJk0bj9o16f9U1Sl52XDg=;
	b=oLYyCQi9ugctgm1NNG19H9Oc4+pK3jktGywPloUfHHlJzQ2OUH1oWHXDxfYHGJAExSYr
	 ymRYBgcYcdhlSrVv2bhQZY1GWX8q6Lq6jaROWRVBahi8iexoJsCUnRBB1EYQaIBhLmuJG
	 H9TmyOnT9u3DoWbo3KCJkm6ukuWAqH6yXUu5QVZ0f8q6KgqVzkQsg2UFWJSXoSW+bSqR4
	 OJs181bETnyVwBiGUCfWxJ7m/70bFDTxQNwGChIo36iNsxEjIMclpUpwkcWoRvyO3jRhp
	 NWzAXqC/tMD9nQHBprVKQosbUcHCTWiXLXvb79e4O71UHRYguU1xjRaPTQS5Voe9qiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGDfwAXe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32B69606A31D
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 11:06:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGDfwAXe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0F9A1F01562;
	Sun, 13 Dec 2026 11:06:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797159992;
	bh=x7+m0cKwoDHHofi8jI7CkGCJk0bj9o16f9U1Sl52XDg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZGDfwAXeSJn/4eD6zlQxRN9r9I8utaNu+xPTuDQrAmFFJXn5QZyYzf8JzuMUpN8n5
	 OUwJtSWTFDFMb7//HbC89KY/xwzpQo47E9NvslpwC7GJEOlRU0bLCVDVmYnUd14+WK
	 99VyKSmpnFRpyiLPZnnX1qF3ZT8RrBa+R1BNFbDODAmQR3AkArBoRKEhUAJA2O0Ko1
	 HhqzL4GK0FopxCqTSzKmbcDt0dBcqVOefeH2kPcQjZBZYqhsXWxDqeT/qNdSSwXK+O
	 prT6CiqZ832F+JKQUWWW3JGJDddZmqNlp9b3WKwViRktN+vpWbWRyIPSQP4NU1epPN
	 ToPSHMBuS1R3w==
Message-ID: <sashiko-outbox-266661@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] usb: gadget: uvc: look up the string ids of the
 function at bind time
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vineet Thakran" <vineet789thakran@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261213105353.239790-3-vineet789thakran@gmail.com>
References: <20261213105353.239790-1-vineet789thakran@gmail.com>
 <20261213105353.239790-3-vineet789thakran@gmail.com>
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
Date: Sun, 13 Dec 2026 11:06:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: gadget: uvc: unlocked string pointer dereference in
  uvc_function_bind()
--

commit 6dde82095b60090af11a4c9b8c5b1ddd887444dc
Author: Vineet Thakran <vineet789thakran@gmail.com>

usb: gadget: uvc: look up the string ids of the function at bind time

This commit replaces the cached string descriptor indices in struct
f_uvc_opts with pointers to the linked struct gadget_string objects,
reading their current ids at bind time in uvc_function_bind().

> diff --git a/drivers/usb/gadget/function/f_uvc.c b/drivers/usb/gadget/fun=
ction/f_uvc.c
> index 76cb5b8040301..5ebccf669c309 100644
> --- a/drivers/usb/gadget/function/f_uvc.c
> +++ b/drivers/usb/gadget/function/f_uvc.c
> @@ -798,13 +798,14 @@ uvc_function_bind(struct usb_configuration *c, stru=
ct usb_function *f)
>  		goto error;
>  	}
> =20
> -	uvc_iad.iFunction =3D opts->iad_index ? cdev->usb_strings[opts->iad_ind=
ex].id :
> +	uvc_iad.iFunction =3D opts->iad_string ?
> +			    cdev->usb_strings[opts->iad_string->usb_string.id].id :
>  			    us[UVC_STRING_CONTROL_IDX].id;
> -	uvc_streaming_intf_alt0.iInterface =3D opts->vs0_index ?
> -					     cdev->usb_strings[opts->vs0_index].id :
> +	uvc_streaming_intf_alt0.iInterface =3D opts->vs0_string ?
> +					     cdev->usb_strings[opts->vs0_string->usb_string.id].id :
>  					     us[UVC_STRING_STREAMING_IDX].id;
> -	uvc_streaming_intf_alt1.iInterface =3D opts->vs1_index ?
> -					     cdev->usb_strings[opts->vs1_index].id :
> +	uvc_streaming_intf_alt1.iInterface =3D opts->vs1_string ?
> +					     cdev->usb_strings[opts->vs1_string->usb_string.id].id :
>  					     us[UVC_STRING_STREAMING_IDX].id;

[Severity: Medium]
Can these unlocked dereferences of opts->iad_string, opts->vs0_string,
and opts->vs1_string race with uvc_func_drop_link() and cause a NULL
pointer dereference?

uvc_func_allow_link() and uvc_func_drop_link() update these pointers
under opts->lock, while uvc_function_bind() runs without opts->lock
here and evaluates each pointer twice:

CPU0                                    CPU1
uvc_function_bind()
  if (opts->iad_string)  /* non-NULL */
                                        configfs_unlink()
                                          uvc_func_drop_link()
                                            mutex_lock(&opts->lock)
                                            opts->iad_string =3D NULL
                                            mutex_unlock(&opts->lock)
  opts->iad_string->usb_string.id
    <-- NULL pointer dereference

The pointers hold no config_item reference of their own and rely on
configfs keeping the target pinned until drop_link() returns, so an
unlocked read can also race with unpinning the gadget_string.

Wrapping these assignments in scoped_guard(mutex, &opts->lock),
matching the opts->extension_units loop just above, serializes bind
against uvc_func_drop_link().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213105353.2397=
90-1-vineet789thakran@gmail.com?part=3D2
