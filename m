Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796349182;
	b=p/9I7w0zttB5xJtHFVzRF7zHZV5lFr9NLAYt1Bo53ebhSu3I1FMEaUmJKban+QM80bsn
	 Y/SF57eZURjxNoJDN5z7zdWMenBC2ZcdHMRqAT9E8jm1mDgzjHfzvA+/6T0GT+MFyetgZ
	 uISHwfxuNnW9MU1NRKkxhDs6WAe4x0qfbyRLcdH/hte5/y6aERP/3S696cobERWk1OPdJ
	 lBjwpRrLV9UFX6MeaDIQb04OwC3YXjWtkmy/GnV2ktUmJQ4J1eAUuAprSxx8WYWIucRgm
	 QHn079nRz5Hqread8O4kBSRwUio2yhEBQEmpU7J2cyWv9LwkFDV8fMxr1cGETQPtg4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349182;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=dMRiO+DH6T/Zv1JPNhLpYYofJwaaHxuYjgqCPPINg9I=;
	b=smLKVl5YSGie1SCfVwfjXMaPof6FY22iu7nO/XkQKstUzsJXpr4Wzlk17uJaWZjKY9nc
	 LCRztw7P9DoLc3yqEcJyzG87nj+uJ8pRqcjAGc4Q83OuPkMXQYjKgSDWTu3wFh//uxdlL
	 FA5UXlUHHDSVmb9u2td8+ny0D44k5KHwP1VcskFrCrU8G4Q+8o62dnSDLF/yE6XrBZ2U/
	 d028abhIJ4sY95JkDtb2v/ib8IpOVL97cl6Gd3fX06l1nyURJgHQL0AY9hiZzEZarHeYj
	 kYPothkKy5KnyQRnbzMRlGuXlMq14dnH9Uu+VwgCg/+GoLnpPJfwKXPojN5sRA2cZEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VyLoD3Mf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D3D606A322;
	Fri,  4 Dec 2026 01:53:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VyLoD3Mf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B0721F000C2;
	Fri,  4 Dec 2026 01:53:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796349181;
	bh=dMRiO+DH6T/Zv1JPNhLpYYofJwaaHxuYjgqCPPINg9I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VyLoD3MfWRQG4pAj4hTzeRlxZHZrK/dC2pvhRpHlp3rSLHqdXmMAiFLpoJj3xnv3q
	 xkV/Cy7bAvnLJ1H5mhpclrPEA27EK1P3Sqg7BwXyTKESy1u6tCK/GqrYBDyuwS9DMp
	 DMuPom370m3f8GeoZ+xeoWxOaFOQxR+KamskG4GPwCzjLKXW08QuOB1h/3QemptSmc
	 O4ZmhsHEJDvYoJepdzwH9pwOXUqZdCDtLghuqe59zYwWjslhpdobLfVWHFJp2ajRl+
	 7qHV24glV7jilCb2YBbDLKOt6f3GbYehCzJBBYssuHozoxOOu/KS1OMBCC7Co67tH9
	 B4s4YtE5ynMkw==
Message-ID: <sashiko-outbox-248917@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 2/6] usb: gadget: udc: crg: Add hardware definitions
 and structs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Petar Stepanovic" <pstepanovic@axiado.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261203-axiado-ax3000-usb-device-controller-v8-2-d5ff04febd4d@axiado.com>
References: <20261203-axiado-ax3000-usb-device-controller-v8-0-d5ff04febd4d@axiado.com>
 <20261203-axiado-ax3000-usb-device-controller-v8-2-d5ff04febd4d@axiado.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 01:53:01 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] usb: gadget: crg: TRB tracepoints leak stale tail bytes and
  format eagerly
- [Medium] usb: gadget: crg: crg_udc_ep_clear_enabled() directly mutates
  usb_ep.enabled
- [Low] usb: gadget: crg: commit message omits tracepoints, debug
  helpers, MAINTAINERS
--

commit d339b40b5ba3f303546cd716f68ba74376410e20
Author: Petar Stepanovic <pstepanovic@axiado.com>

> usb: gadget: udc: crg: Add hardware definitions and structs
>
> This patch introduces the hardware definitions, register offsets, and
> fundamental data structures for the Axiado AX3000/AX3005 USB Device
> Controller driver.
>
> Co-developed-by: Krutik Shah <krutikshah@axiado.com>
> Signed-off-by: Krutik Shah <krutikshah@axiado.com>
> Co-developed-by: Naveen Kumar Rajgiri Bassappa <rbnaveenkumar@axiado.com>
> Signed-off-by: Naveen Kumar Rajgiri Bassappa <rbnaveenkumar@axiado.com>
> Co-developed-by: Tzu-Hao Wei <twei@axiado.com>
> Signed-off-by: Tzu-Hao Wei <twei@axiado.com>
> Signed-off-by: Petar Stepanovic <pstepanovic@axiado.com>

[Severity: Low]
This patch also adds the ftrace tracepoints in crg-udc-trace.h, the debug
decode helpers in crg-udc-debug.h, and the MAINTAINERS entry, none of which
are mentioned in the commit message.  Could the changelog mention those
additions as well?

[ ... ]

> diff --git a/drivers/usb/gadget/udc/crg/crg-udc-trace.h b/drivers/usb/gad=
get/udc/crg/crg-udc-trace.h
> new file mode 100644
> index 0000000000000..672a719a041bb
> --- /dev/null
> +++ b/drivers/usb/gadget/udc/crg/crg-udc-trace.h

[ ... ]

> +DECLARE_EVENT_CLASS(
> +	crg_udc_log_trb,
> +	TP_PROTO(struct crg_udc_ep *udc_ep, struct crg_transfer_trb *trb),
> +	TP_ARGS(udc_ep, trb),
> +	TP_STRUCT__entry(__string(name, udc_ep->usb_ep.name)
> +				 __field(struct crg_transfer_trb *, trb)
> +					 __dynamic_array(char, decoded,
> +							 CRG_MSG_MAX)),
> +	TP_fast_assign(__assign_str(name); __entry->trb =3D trb;
> +		       crg_udc_decode_trb(__get_dynamic_array(decoded),
> +					  CRG_MSG_MAX, trb);),
> +	TP_printk("%s: trb %p, %s", __get_str(name), __entry->trb,
> +		  __get_str(decoded)));
> +
> +DEFINE_EVENT(crg_udc_log_trb, crg_udc_queue_trb,
> +	     TP_PROTO(struct crg_udc_ep *udc_ep, struct crg_transfer_trb *trb),
> +	     TP_ARGS(udc_ep, trb));
> +
> +TRACE_EVENT(
> +	crg_udc_event_trb, TP_PROTO(struct crg_event_trb *trb), TP_ARGS(trb),
> +	TP_STRUCT__entry(__field(struct crg_event_trb *, trb)
> +				 __dynamic_array(char, decoded, CRG_MSG_MAX)),
> +	TP_fast_assign(__entry->trb =3D trb;
> +		       crg_udc_decode_event_trb(__get_dynamic_array(decoded),
> +						CRG_MSG_MAX, trb);),
> +	TP_printk("trb %p, %s", __entry->trb, __get_str(decoded)));

[Severity: Medium]
Do crg_udc_log_trb and crg_udc_event_trb leak stale tail bytes into raw
trace records?

Both events reserve a 200-byte dynamic array and fill only a short
NUL-terminated prefix via scnprintf() in TP_fast_assign().  Neither
perf_trace_buf_alloc() nor ftrace zeroes the event body, so the trailing
bytes expose stale prior tracepoint data to raw readers like trace_pipe_raw.

Calling scnprintf() in TP_fast_assign() also adds formatting overhead on
the hot enqueue and IRQ paths, bloats each record to 200 bytes instead of
8, and prevents numeric filtering.

Since crg_udc_decode_trb() and crg_udc_decode_event_trb() only read dw2
and dw3, recording those two u32 fields and decoding in TP_printk() with
__get_buf(CRG_MSG_MAX), as crg_udc_portsc does, would avoid both issues.

[ ... ]

> diff --git a/drivers/usb/gadget/udc/crg/crg-udc.h b/drivers/usb/gadget/ud=
c/crg/crg-udc.h
> new file mode 100644
> index 0000000000000..d6cc8641be28d
> --- /dev/null
> +++ b/drivers/usb/gadget/udc/crg/crg-udc.h

[ ... ]

> +/* Keep usb_ep_disable() in the driver until the last giveback returns. =
*/
> +static inline void crg_udc_ep_clear_enabled(struct crg_udc_ep *ep)
> +{
> +	if (ep->nuking)
> +		ep->clear_enabled_on_nuke =3D true;
> +	else
> +		ep->usb_ep.enabled =3D false;
> +}

[Severity: Medium]
Should crg_udc_ep_clear_enabled() be clearing ep->usb_ep.enabled directly?

struct usb_ep.enabled is owned by the gadget core in udc/core.c.  Clearing
it inside the UDC driver makes later usb_ep_disable() calls return early
without invoking ep->ops->disable(), and causes functions like f_ecm to
skip teardown such as gether_disconnect() in ecm_disable() and leak request=
s.

Writing ep->usb_ep.enabled under udc_lock also races with usb_ep_enable()
and usb_ep_disable(), which access ep->enabled without udc_lock.  Tracking
driver endpoint state in a private field of struct crg_udc_ep instead
would leave ep->usb_ep.enabled owned by the gadget core.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-axiado-ax3=
000-usb-device-controller-v8-0-d5ff04febd4d@axiado.com?part=3D2
