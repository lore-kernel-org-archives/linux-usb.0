Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798222397;
	b=k/wpD1N+lrufU3f/Vkfe7qhkkS04J3vdp6ugByNWt6TvxefYdh3IP+BvRQLAoLEtH7n0
	 KWFNQKyYUg7o8lDZM02y+02GrWQM/rZ82H2V5nWPMCPWffCdJnmdQpqNvyValtKFqlymw
	 g69wIP1bsK/GrLOh7GzMkwHT8EHllsYzkdUeonwX12GWjB5rU8Qusb55cWLCHSfkuf4cu
	 a90Y90ayV7Pe5MTNselJOVwHPTEd4fMP3m9DXQpM6u7+HdypQ2qDJwnet9k9zftxVxdlR
	 8Q2w4eI1je7O9dp5iGkzJlnd4l/YOENnS5NP0jYZJtNOhnp0zESlJaYwd44us0m1sQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798222397;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dlggjyayVBsKkHLNoRW8cGte1k4LF4I+VwKd3ujcOt4=;
	b=a6YDfi/Aeiee9YxKLCEqP/+EWiN0ot7bDPysAZqdYxT9lL+Y3YBSIHYWOZyRlBstrS/z
	 CTidbarrIQrIRlM/VPZkzgv/gYlMmMbFy57NZOluPz419krE3EjlwKJEyanQ66qAwj0o4
	 67vQt5/Qe0gyTIak07S1TtXePJ2vPFmjYDDOhyxgsVtoTXRJYJiXiuX/HL4814/Hryri1
	 n7Pwe2HtthWXjT9r0/bza1EgwYLMqFmoLwOM1/gJO5XghWc/+u+MH//E0LADX6LJAqiZ0
	 vTQybK5hUmcrOOrvM7BKIiRk5hPhYCsO9iqMZ/wwBijt6un4zTj9gfMTHhxogH7/Zpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="V03A4/VJ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC039606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 18:13:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V03A4/VJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C7301F000D9;
	Fri, 25 Dec 2026 18:13:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798222397;
	bh=dlggjyayVBsKkHLNoRW8cGte1k4LF4I+VwKd3ujcOt4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V03A4/VJUBRIxCBTvaOMTEwzGa/aYPeNmiASB582rS8uFw5Z7gJ1XWrau2ySwCvHk
	 AzjUhHKZarr4+BLwx6x4SJfvgQ/mIIK6qWRC3YFSha5AVkj1YzubI+dR/lkA7K/SQq
	 RQGaZW6RYa+saUyyUpMXUgUHqGRpPFIrcTGlcPORr6jX00m7lHrvYrvMfNDELaHVyg
	 WuRrysFQChCdMfpGGkxi0qTyhXBdcRWOSzJwfbyHFSNTu2LHhhqTsvKGFY3eG0rIIF
	 haXzeahgnJUKa3NTSnw6tx5CMBT1EpL+5VTNpy5TMV+I05ZkdNcDxMnS+3jdtTjf2P
	 36++ncSLFi2Jg==
Message-ID: <sashiko-outbox-288393@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: f_tcm: detach the tpg before freeing it on
 rmdir
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ibrahim Zain" <zeroxjacks@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <1798221552.1609-1-zeroxjacks@gmail.com>
References: <1798221552.1609-1-zeroxjacks@gmail.com>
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
Date: Fri, 25 Dec 2026 18:13:17 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: gadget: f_tcm: unsynchronized gadget_connect skips
  usbg_detach()
- [Low] usb: gadget: f_tcm: duplicate forward declaration of
  usbg_detach()
--

commit f3b2282359cbbd67ea7fd6dfb1a473aab06556a1
Author: Ibrahim Zain <zeroxjacks@gmail.com>

usb: gadget: f_tcm: detach the tpg before freeing it on rmdir

This commit detaches the gadget in usbg_drop_tpg() when tpg->gadget_connect
is set, so that an enabled TPG unregisters its gadget before freeing the
usbg_tpg.

> diff --git a/drivers/usb/gadget/function/f_tcm.c b/drivers/usb/gadget/fun=
ction/f_tcm.c
> index 3af28419a8bca..bc9d4ef978f12 100644
> --- a/drivers/usb/gadget/function/f_tcm.c
> +++ b/drivers/usb/gadget/function/f_tcm.c
> @@ -1748,6 +1748,7 @@ static struct se_portal_group *usbg_make_tpg(struct=
 se_wwn *wwn,
>  }
> =20
>  static int tcm_usbg_drop_nexus(struct usbg_tpg *);
> +static void usbg_detach(struct usbg_tpg *);

[Severity: Low]
usbg_detach() already has an identical forward declaration right above
usbg_enable_tpg().  Can that existing declaration be moved up here instead =
of
duplicating it?

[ ... ]

> @@ -1756,6 +1757,16 @@ static void usbg_drop_tpg(struct se_portal_group *=
se_tpg)
>  	unsigned i;
>  	struct f_tcm_opts *opts;
> =20
> +	/*
> +	 * Dropping an enabled tpg never goes through fabric_enable_tpg(), so
> +	 * the gadget may still be bound here and the function's command paths
> +	 * keep dereferencing fu->tpg after this function frees it.  Detach
> +	 * first: tcm_unregister_callback() unregisters the gadget, which is
> +	 * what the enable=3D0 path already does.
> +	 */
> +	if (tpg->gadget_connect)
> +		usbg_detach(tpg);

[Severity: Medium]
Can a race on tpg->gadget_connect cause usbg_drop_tpg() to skip usbg_detach=
()
and free tpg while the gadget is still attached?

Concurrent writes to the configfs enable attribute through separate file
descriptors run target_fabric_tpg_base_enable_store() in parallel, and
neither it nor usbg_enable_tpg() holds a lock serializing se_tpg->enabled,
usbg_attach()/usbg_detach(), and tpg->gadget_connect.  Starting from an
enabled TPG:

CPU0                              CPU1
write 0 to enable                 write 0 to enable
  usbg_enable_tpg(tpg, false)       usbg_enable_tpg(tpg, false)
    usbg_detach(tpg)                  usbg_detach(tpg)
                                      tpg->gadget_connect =3D 0
                                  write 1 to enable
                                    usbg_enable_tpg(tpg, true)
                                      usbg_attach(tpg)
                                      tpg->gadget_connect =3D 1
    tpg->gadget_connect =3D 0
                                  rmdir -> usbg_drop_tpg()
                                    if (tpg->gadget_connect) // false
                                    kfree(tpg)  <-- gadget still attached

Because CPU0's stale store clears tpg->gadget_connect after CPU1 re-attaches
the gadget, usbg_drop_tpg() skips usbg_detach() and frees tpg, leaving a
connected USB host able to trigger a use-after-free on fu->tpg.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/1798221552.1609-1-z=
eroxjacks@gmail.com?part=3D1
