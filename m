Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798123431;
	b=4NcHaA5P2rONfvhkMjeLFIkbSr3yiqf/FukghEKatIWvm+RT60BUbWXDT+C9oGDvsnJi
	 887Cj61i0QWMGGrFzLfp56aXA4kF7mI35g7jyhmRbNt1XKMe51JLYvKfwlwzIwRYNScoS
	 UzuP3FePuGLKdQRDAgfPTBxyQZKs6NE8jiJzkfkmauaMxDdfPXTHYnQ/nj0FH4oHKFeQX
	 EilG8dVzqEwLOcbtKTzUuUghlEG0bZQXO7/Q4GfoslQv7eFbQftA0FZtfFbDDd3gyV9Bv
	 xW5I7c5YSWvL0tkf5mkuGiKHZfqKn1tYxS/z5RGmR4f87UrZWO+TwMf015T+qL5r2zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798123431;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GrJQt5dKisiWOG+0fyIpDv1I2OxqMmHDQG14VqsJ7b8=;
	b=WizO2K2u03PybYOo1YjTDo2bhhiBztyDbBNrKATA7IqwuWtesHxjqclzTBxvZSNUWG0+
	 Z7w3hpBf8SlBVgk1H+iMyxWHBih1xYqMG1NYPp2dg/JxrtUshzibumJbtO2vcUhXtfDz4
	 XNtSdnrQqKU01DAsHn7d4S2EuCvxbakeuioksO4HYKw4FYjAhD89gTKljiBKBAD5H/IQK
	 gW5LYFdmE7xp5crsus4WxGkJSjXZEXAXQScEMpO5VJKCXnci/xXLT25sPUkov3KfboOli
	 FnnHH266ukjXtUM+lwEwGIS3sOvHaTxaaDS1CVirjCEP89R0GODIDEzuymG4U48K+hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d1yvVeh0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E272606A31A;
	Thu, 24 Dec 2026 14:43:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d1yvVeh0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF4E81F000D9;
	Thu, 24 Dec 2026 14:43:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798123431;
	bh=GrJQt5dKisiWOG+0fyIpDv1I2OxqMmHDQG14VqsJ7b8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d1yvVeh0jqoMfnGcYX+5jbFSdMATcNM/AK/Eriq4rZgN11XzBAfhqO4QH+4yZ6V0q
	 eFfXgEm+86Gol5cKjwq6lMutm/MlpaC8WXVSklkRBGIObQkfTtYvQxLfiTycx1OXz/
	 s1eJdn4uOKcsXkAMCE5lwnx/U3i6wYZ3LSkfDaR3lSlr/voR8taXsrrMis2sJ0CkcD
	 r6YDPaUbSyR2mgg3KOkXEM7VFKhYPXV1bCGSplKE2ZQb3x7XPUxzjhMsDhSwqfxinj
	 p0uFPw3X+aUfqkLK0+8flp79qSKcBN4HCoQ6YVeJmM9p2E5eQYJ8a2PGUL+e+hfq4L
	 NbxWch7VNJuWA==
Message-ID: <sashiko-outbox-287439@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 3/6] usb: gadget: udc: crg: Add ring and transfer
 management
Reply-To: sashiko-reviews@lists.linux.dev
To: "Petar Stepanovic" <pstepanovic@axiado.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224-axiado-ax3000-usb-device-controller-v9-3-7f45ec1ce2eb@axiado.com>
References: <20261224-axiado-ax3000-usb-device-controller-v9-0-7f45ec1ce2eb@axiado.com>
 <20261224-axiado-ax3000-usb-device-controller-v9-3-7f45ec1ce2eb@axiado.com>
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
Date: Thu, 24 Dec 2026 14:43:50 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] usb: gadget: crg: inconsistent 64-bit ERDP write order across
  ring helpers
- [Medium] usb: gadget: crg: hardcoded 1 ms IMOD in
  crg_udc_init_event_ring()
--

commit 2211c33cd697dbc7c554229b3f459647aa6bf20f
Author: Petar Stepanovic <pstepanovic@axiado.com>

usb: gadget: udc: crg: Add ring and transfer management

This commit adds the event ring, transfer ring, and TRB management helpers
for the Axiado AX3000/AX3005 USB device controller driver.

> diff --git a/drivers/usb/gadget/udc/crg/crg-udc-ring.c b/drivers/usb/gadg=
et/udc/crg/crg-udc-ring.c
> new file mode 100644
> index 0000000000000..64468d372df33
> --- /dev/null
> +++ b/drivers/usb/gadget/udc/crg/crg-udc-ring.c
> @@ -0,0 +1,664 @@

[ ... ]

> +	writel(CRG_ERST_SIZE, &uicr->erstsz);
> +	writel(lower_32_bits(udc_event->event_ring.dma_addr) |
> +		       CRG_U3DC_ERDPLO_EHB,
> +	       &uicr->erdplo);
> +	writel(upper_32_bits(udc_event->event_ring.dma_addr), &uicr->erdphi);
> +	writel(lower_32_bits(udc_event->erst.dma_addr), &uicr->erstbalo);
> +	writel(upper_32_bits(udc_event->erst.dma_addr), &uicr->erstbahi);
> +
> +	/* Interrupt moderation: 4000 * 250ns =3D 1ms */
> +	writel(4000, &uicr->imod);

[Severity: Medium]
Should uicr->imod be hardcoded to 4000 (1 ms) in crg_udc_init_event_ring()?

All 32 endpoints share one interrupter with a 256-entry event ring.  Capping
completions at 1000 IRQs/s adds up to 1 ms of latency per phase on
synchronous workloads like EP0 control transfers and increases the risk of
event ring overflow (CMPL_CODE_EVENT_RING_FULL_ERR) under bursty traffic.

Other xHCI-style UDC drivers such as cdnsp-gadget and tegra-xudc override
the 1 ms hardware default to 0.

[ ... ]

> +static int crg_udc_update_erdp(struct crg_gadget_dev *udc, int index, u3=
2 ehb)
> +{
> +	struct crg_udc_event *event =3D &udc->udc_event[index];
> +	struct crg_uicr __iomem *uicr =3D udc->uicr[index];
> +	dma_addr_t erdp =3D event_trb_virt_to_dma(event, event->evt_dq_pt);
> +
> +	if (dma_mapping_error(udc->dev, erdp))
> +		return -EINVAL;
> +	writel(upper_32_bits(erdp), &uicr->erdphi);
> +	writel(lower_32_bits(erdp) | ehb, &uicr->erdplo);
> +	return 0;
> +}

[Severity: High]
Why does crg_udc_update_erdp() write uicr->erdphi before uicr->erdplo,
while crg_udc_init_event_ring() writes erdplo before erdphi?

Whichever register write latches the 64-bit ERDP and acts on the RW1C EHB
flag, one of these two paths violates the hardware commit order.  If
hardware commits on erdphi, every runtime crg_udc_update_erdp() leaves the
new erdplo and EHB clear uncommitted, stalling event processing.

If hardware commits on erdplo, crg_udc_init_event_ring() commits a torn
64-bit ERDP whenever the event ring is allocated above 4 GiB, which is
enabled by the 64-bit coherent DMA mask in crg_udc_probe().  Both paths
should use the same 64-bit write order required by the controller.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-axiado-ax3=
000-usb-device-controller-v9-0-7f45ec1ce2eb@axiado.com?part=3D3
