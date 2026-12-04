Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796349797;
	b=ntjqrIdPzGw5Fi8yJjw6cbSjTVYlszdJhlxAeEjAyMb69VCizUKkvIeV3VVBBTDFxBUL
	 iEXGQoCNJdMbEbqMWCK2oaJ0PkmtPhakheSzByJJxe4l3avmZJ6lmLoxQ4knyfzc/XxcQ
	 hzeHKVIzRH+XgPQkBMpMaABL9++ZBH4xMoE6RGoBJeyCrdtKso4OwxL/u21DOx0+ikcLV
	 mQNLXA4Zl7W1ItsXssVHnfKTQcq+hzfFKWIiuXlBBxFFW91pzdOcwmAal11x4bHakRyGN
	 qrhQaPie6KZErxQaHlLaYW+P9iIW4oi1nJyrZknrzb8fVTCDZ8fy6mfkhRoeD+Y3wow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349797;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=0C2p+EshM1XtZ5l1Q7OaA8b2HUU4W999e0lPMA4ELZg=;
	b=YFr1MUpMYGgy8fjWnhrIUTuFLoOktwbNejMcypCUphj5+x4SSSNqhPqY4jO/uns6CTFd
	 B8GCe+9Mv0wCKMeH/UVj/HRwRKJjZzGMiKnz5Jdu5VBRfTLup5bEPItwP9YFRxMPo7CXO
	 Zj9kZ/4LeDNQdtmoy+z2jSUg8PhYqbtlb/oJdBl3uCIhLq952cJ0DLqIsFDzFmqQWD8MJ
	 1SXM+VCi/C52hAuNx/aJcV59UFNbzJ9SIcTa/9yLQvHM8W+NZIOjcM+7gPv+dIkLPaYaZ
	 6TalPnCw7MC6I56j7EWqBV4BhAgREQ7z8QCPlMzwf1oTr2KGzrXEVUkOqjaE7DnXNkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="e6/htpqQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3C24606A322;
	Fri,  4 Dec 2026 02:03:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e6/htpqQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B9461F000C2;
	Fri,  4 Dec 2026 02:03:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796349797;
	bh=0C2p+EshM1XtZ5l1Q7OaA8b2HUU4W999e0lPMA4ELZg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e6/htpqQ9USX/kSzPdnoiY0H4zfMoZUxE4LYdGfKpaM6cPiLI4M29b3qKOWTAzmd0
	 HHT08Yg+nusCYW3IxtSkN5eb8WgKxv2FesQ+OwmGl7ctkwnzZ2BbibUrDezfvkHBYO
	 +0Z+If9ya651efMcUIMYCdy85HhaZnk7M9aLIrjTqIHCB3DTNrc/EE7UmYid0hqz8H
	 FXR3ZeWwI2tnB7VVuezkdhdPyue+U6Fut55SaUQbOwS1/vgqHUHDK1rIVoQ8x+2w9t
	 t0IkfOgdAelqVDYe1PU/+M72J1eEyaEuF3/65XRn5wQ1zYhSe9qWjHN2aYyo6AoBOj
	 QL0J9ztqLi1Ew==
Message-ID: <sashiko-outbox-248935@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 4/6] usb: gadget: udc: crg: Add endpoint 0 handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Petar Stepanovic" <pstepanovic@axiado.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261203-axiado-ax3000-usb-device-controller-v8-4-d5ff04febd4d@axiado.com>
References: <20261203-axiado-ax3000-usb-device-controller-v8-0-d5ff04febd4d@axiado.com>
 <20261203-axiado-ax3000-usb-device-controller-v8-4-d5ff04febd4d@axiado.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 02:03:16 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] usb: gadget: crg: setfeaturesrequest() accepts reserved test
  mode selector 6
- [Low] usb: gadget: crg: unused-but-set variable sel in setselrequest()
--

commit 6c30ff6815aed356c055827a163e2d8f4ed0589e
Author: Petar Stepanovic <pstepanovic@axiado.com>

usb: gadget: udc: crg: Add endpoint 0 handling

This patch adds endpoint 0 setup packet, status stage, and control
transfer handling for the Axiado AX3000/AX3005 UDC driver.

> diff --git a/drivers/usb/gadget/udc/crg/crg-udc-ep0.c b/drivers/usb/gadge=
t/udc/crg/crg-udc-ep0.c
> new file mode 100644
> index 0000000000000..dbc9780050c71
> --- /dev/null
> +++ b/drivers/usb/gadget/udc/crg/crg-udc-ep0.c
> @@ -0,0 +1,1270 @@

[ ... ]

> +		case USB_DEVICE_TEST_MODE: {
> +			u32 u_pattern;
> +
> +			if (b_request !=3D USB_REQ_SET_FEATURE ||
> +			    crg_udc->gadget.speed !=3D USB_SPEED_HIGH ||
> +			    crg_udc->device_state < USB_STATE_DEFAULT ||
> +			    (index & 0xff) || (index >> 8) =3D=3D 0 ||
> +			    (index >> 8) > 6)
> +				goto set_feature_error;
> +			u_pattern =3D index >> 8;
> +			crg_udc->set_tm =3D u_pattern;
> +			crg_udc->setup_fn_call_back =3D &set_test_mode_cmpl;

[Severity: Low]
Should this upper bound be USB_TEST_FORCE_ENABLE (5) rather than 6?

Standard USB 2.0 test mode selectors in include/uapi/linux/usb/ch9.h run
from USB_TEST_J (1) through USB_TEST_FORCE_ENABLE (5), while selector 6
is reserved.  Accepting wIndex 0x0600 lets set_test_mode_cmpl() write
the reserved value 6 into uccr->u2portpmsc instead of stalling EP0.

[ ... ]

> +static void setselrequest(struct crg_gadget_dev *crg_udc, u16 value, u16=
 index,
> +			  u16 length)
> +{
> +	struct crg_udc_request *udc_req_ptr =3D crg_udc->status_req;
> +	struct crg_udc_ep *udc_ep_ptr =3D &crg_udc->udc_ep[0];
> +	struct usb_set_sel_req *sel;
> +	int ret;
> +
> +	if (!udc_req_ptr || crg_udc->status_req_callback_pending ||
> +	    !list_empty(&udc_req_ptr->queue) ||
> +	    crg_udc->device_state =3D=3D USB_STATE_DEFAULT || value || index ||
> +	    length !=3D sizeof(struct usb_set_sel_req)) {
> +		crg_udc_set_ep0_halt(crg_udc);
> +		return;
> +	}
> +
> +	kfree(udc_req_ptr->usb_req.buf);
> +
> +	udc_req_ptr->usb_req.buf =3D kzalloc_obj(*sel, GFP_ATOMIC);
> +	if (!udc_req_ptr->usb_req.buf) {
> +		crg_udc_set_ep0_halt(crg_udc);
> +		return;
> +	}
> +
> +	sel =3D udc_req_ptr->usb_req.buf;
> +	udc_req_ptr->usb_req.length =3D sizeof(*sel);

[Severity: Low]
Will assigning sel here trigger a -Wunused-but-set-variable warning under
W=3D1 builds?

sel is never read because kzalloc_obj(*sel, GFP_ATOMIC) and sizeof(*sel)
only inspect its type, so this breaks W=3D1 builds with CONFIG_WERROR=3Dy.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-axiado-ax3=
000-usb-device-controller-v8-0-d5ff04febd4d@axiado.com?part=3D4
