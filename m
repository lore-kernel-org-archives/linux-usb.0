Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726544;
	b=qAF1AGuqcSmF3wnAwnsC2MBo+unQpP2Nbh78fTB+IpsbLGZ5r2vni6y8H4OwKbDJU1Uy
	 7W7Mu9Rys8s2JPvrWOX3pkveTqM0GwznfyFAaDZSdv8jp1CpOEMIElFl0QNcf7pX0SI2e
	 T/HshYytef2iOTCMoJcNmDWJDPcvzSI01G7ioiRLDbzuNHCsbLflZGCaSsYYC0M9ME2Wh
	 PrLIMaetgGe+vJikmFvBvt3tu4wi0733pUOBU67CY9+Lkp0SBlessmqY2ek8IIrrtB5hV
	 ImRDx5V1eeAUxaXJ94P9j2DWoyVws9JC6RiXP0ckUjJiIR4uUBsqzhzd6ejmfuotQyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726544;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uhQNfblUI6x3YfX/tr7jvU5TB0fuszb4pifYONHbaSw=;
	b=OW3MiYOTMsULm7guX8DtH72n+SefipEi5DLiE9hP5zkAYFvRW+4S+dTSqQRPTj+XNMPP
	 imCNiZBji4oJ2ORKk6TKJikwIEet8kYkzjwCEeb5fu30UW+bBNpYVNoN5vxpa8ROMSvJw
	 cWqZPdq9J1vgjHAUgA04CTTyJ5SXNc3HS79+Lmh86xCwgBubbyua5QUyBKX7mXzgskvf+
	 P9opaey4Stpcj8CTFD7wWuKhSJnrvSEjClsGJV85qOpVqSkZOt7zb+o5emp7LgLiiZRsx
	 mfO00BD30R4IS7o1LFY1pYrui58dZbMmoZdEBS30zWQ2iecf1tJorVKBQdWuBNlsvGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UXJAjJza;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32033606A32D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 10:42:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UXJAjJza
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D348C1F0092B;
	Tue,  8 Dec 2026 10:42:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796726543;
	bh=uhQNfblUI6x3YfX/tr7jvU5TB0fuszb4pifYONHbaSw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UXJAjJzao5MzXKlx1e+TYfEq62yjelvJQPvd/1EHBk2OSSLAIc31E+7sZlvsWZUOF
	 lhByFE2uIY4osJ1+4uqKI74pm+LAUU2S/VgpO6VfgMcTdpM+/Q+EAmHzxT9oxqGTM3
	 MuPS+sDFbSxNFpn6Q3796c8CTt/buVqvXjxIlJK1hcZfnRd4+dbf/s9KfRhpe2ZcpR
	 ADdPQ/NLND+OoshuhKT23o32q/oD6Be4FaOcPBB7YnZfevSdDIcw3MdmYU+6e1TfOW
	 CURSOnkG26VzhEMijAu4LpfliYCf1eZNvYlVJeDFMyT3T8JPOeNCFfbeWkiEpZ+gAS
	 kleB4zounEkkg==
Message-ID: <sashiko-outbox-256218@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] xhci: skip configure endpoint when dropping
 endpoints of a disconnected device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Henry Tseng" <henrytseng@qnap.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261208102213.14704-2-henrytseng@qnap.com>
References: <20261208102213.14704-1-henrytseng@qnap.com>
 <20261208102213.14704-2-henrytseng@qnap.com>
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
Date: Tue, 08 Dec 2026 10:42:23 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] usb: xhci: sleep in atomic context freeing stream_info in
  xhci_free_dev()
- [Low] xhci: commit message misstates xhci_reset_bandwidth() call on
  disconnect
--

commit b186b03fdaae749054b20a1ee57e85ea33d4e45c
Author: Henry Tseng <henrytseng@qnap.com>

xhci: skip configure endpoint when dropping endpoints of a disconnected dev=
ice

This commit makes xhci_check_bandwidth() return -ENODEV early without
issuing a Configure Endpoint command when the device is in
USB_STATE_NOTATTACHED and the host does not use XHCI_SW_BW_CHECKING.

> xhci_check_bandwidth() already returns -ENODEV without issuing the
> command when the host is dying or being removed. Do the same when the
> device is in USB_STATE_NOTATTACHED, which usb_disconnect() sets on the
> device and all its children before their endpoints are dropped. The
> caller runs xhci_reset_bandwidth() on -ENODEV, and the rings of the
> dropped endpoints are freed by xhci_free_virt_device() after disable
> slot.

[Severity: Low]
Is the commit message accurate about xhci_reset_bandwidth() running on the
disconnect path?

usb_disconnect() calls usb_disable_device_endpoints() ->
usb_hcd_alloc_bandwidth(dev, NULL, NULL, NULL).  In that !new_config &&
!cur_alt branch, usb_hcd_alloc_bandwidth() ignores the return value of
check_bandwidth() and returns 0 without calling reset_bandwidth(), so
drop_flags stay in virt_dev->in_ctx until xhci_free_virt_device() frees
it.

[ ... ]

> diff --git a/drivers/usb/host/xhci.c b/drivers/usb/host/xhci.c
> index 7f0d34c465f8d..f5613d9bbf975 100644
> --- a/drivers/usb/host/xhci.c
> +++ b/drivers/usb/host/xhci.c
> @@ -3055,6 +3055,9 @@ int xhci_check_bandwidth(struct usb_hcd *hcd, struc=
t usb_device *udev)
> =20
>  	xhci_dbg(xhci, "%s called for udev %p\n", __func__, udev);
>  	virt_dev =3D xhci->devs[udev->slot_id];
> +	if (!(xhci->quirks & XHCI_SW_BW_CHECKING) &&
> +	    udev->state =3D=3D USB_STATE_NOTATTACHED)
> +		return -ENODEV;
> =20
>  	command =3D xhci_alloc_command(xhci, true, GFP_KERNEL);
>  	if (!command)

[Severity: High]
Can returning -ENODEV here defer ep->stream_info teardown to
xhci_free_dev() and call dma_free_coherent() in atomic context?

Skipping the rest of xhci_check_bandwidth() bypasses the unlocked
xhci_check_bw_drop_ep_streams() cleanup, and xhci_reset_bandwidth() does
not free stream_info either.  If a device with bulk streams is
disconnected while usb_set_interface() is running, stream_info stays
attached until xhci_free_dev():

CPU0                              CPU1
usb_set_interface()
  [holds usb_lock_device(udev)]
                                  usb_disconnect()
                                    usb_set_device_state(...,
                                      USB_STATE_NOTATTACHED)
                                    usb_lock_device(udev)  [blocks]
  endpoint[i].streams =3D 0
  usb_hcd_alloc_bandwidth()
    xhci_check_bandwidth()
      -> -ENODEV (stream_info
         left intact)
  usb_unlock_device(udev)
                                  [acquires usb_lock_device(udev)]
                                  usb_unbind_interface()
                                    ep->streams =3D=3D 0, skips
                                    usb_free_streams()
                                  usb_disable_device_endpoints()
                                    xhci_check_bandwidth() -> -ENODEV
                                  xhci_free_dev()
                                    spin_lock_irqsave(&xhci->lock)
                                    xhci_free_virt_device()
                                      ...
                                        dma_free_coherent()
                                          <-- WARN_ON / sleep in atomic

For endpoints with more than 64 stream contexts (exceeding
MEDIUM_STREAM_ARRAY_SIZE, as with UAS drives), xhci_free_stream_ctx()
calls dma_free_coherent() while xhci_free_dev() holds xhci->lock with
IRQs disabled.  This triggers WARN_ON(irqs_disabled()) in
dma_free_attrs() and can sleep (for example via vunmap() on non-coherent
or IOMMU platforms) in atomic context.

Freeing stream_info outside xhci->lock before returning -ENODEV (or in
xhci_free_dev() before acquiring xhci->lock) would avoid freeing coherent
DMA memory with IRQs disabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208102213.1470=
4-1-henrytseng@qnap.com?part=3D1
