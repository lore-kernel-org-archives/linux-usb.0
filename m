Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986922;
	b=rXIXDMJTv2p2rOXTNfCEQDSRFQE5nTKVsX118CXxRRCpSRBc2KNMKrnJc3bW2/wQYMfo
	 O/L7fEROuY1GyTv+oEqlgcCgpPalbyiE9Lqnak4J3fChRdpTqWQRcGtsFp5jDLVjU5fRB
	 hG1PWelL9uk2tuc0igGN2DZMPwDVXhJ9fDsdhxU3iYGbOu4s06U0ccxtSb27uSSNWCh7e
	 Oz+0ggNKNa0miJZCGpIXZa5oblVh5OyhrE7yEE3B8nMVOotHJn4CB0ZKDGngIJGreBbTl
	 jBd9FefMSc4QTP2x9305GITxc8nv8ivdSKO7sJUTAfmZlyzGob9nCTin9w1WhsupQ7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986922;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VLP6QEfZrjF/cU2mOiTvyQU6MeRdBLavPJyVTfRc7rE=;
	b=ETwNjVtbe+8xBCEQ5cT4lEZSwsNskSqIXD24Og+34kdX06Zw/Apd1kkZjw7yEJ+AYwTD
	 ypEsXKWk6i1GKeKZgpwkpqG6w8UMduGBuXopdVXf8hR+zfpFQFi/RumG9IgeVPptT9cxI
	 2Lzhoha0flT2b7R5oKZJ6XMTu6+hjdsvJMFfEqzctlz+Q7GV6zLv/xEcSRjx9CnHABkdL
	 eYo3iyT9oJLaEk7ysmJkJJtI4sJjVyUgVIk3UDBF+LzXcdDzCww/mhiVxmZOUyJxKUJS/
	 bTPf0Qi/Z4uE8VRLO5U7Vir6FAWHm5BMsGJIEZ4F5wDttK+TFvnERAv1Ikn5JxvcknA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lzWV0JMs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7214606A31D
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 11:02:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lzWV0JMs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52E011F00A04;
	Fri, 11 Dec 2026 11:02:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796986922;
	bh=VLP6QEfZrjF/cU2mOiTvyQU6MeRdBLavPJyVTfRc7rE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lzWV0JMsxfScXDGrSbHRi6FuaTRAOSicNqweV3DG1nANtAc0DGVu5YMHcrJU+9dDU
	 2t+u8r6GwS4j/pR1rwakq/zSOC7xyaE2PmqW/gzoCp571NTNwLKNhccm+rcPCjdhjh
	 Qhl4Q6TNNa3ZwxahACTanv4YRETEXyvWY/gzty+naz9E4aPoUJJq1cyLENYGQW3IkH
	 19Au84n4usuyvw/3grLoOqpiR9FpVQjbOqUROkbHGE/uUwFd41OYPl+g4nXfnxasiM
	 XNiN5iKv/OwUWbTva15pZ3J3QWCSsMq4UqtkC5bCCD2TP6qG6aC6WMJsoxXJgweXXh
	 7ERLFH62qyyGg==
Message-ID: <sashiko-outbox-263198@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] xhci: skip configure endpoint when dropping
 endpoints of a disconnected device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Henry Tseng" <henrytseng@qnap.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261211102753.21473-2-henrytseng@qnap.com>
References: <20261211102753.21473-1-henrytseng@qnap.com>
 <20261211102753.21473-2-henrytseng@qnap.com>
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
Date: Fri, 11 Dec 2026 11:02:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] usb: xhci: sleep in atomic context freeing stream_info in
  xhci_free_dev()
--

commit 2e478145de95e5619c4daef6d65b150a314c2fbc
Author: Henry Tseng <henrytseng@qnap.com>

xhci: skip configure endpoint when dropping endpoints of a disconnected dev=
ice

This commit makes xhci_check_bandwidth() return -ENODEV early when the
device state is USB_STATE_NOTATTACHED on hosts without
XHCI_SW_BW_CHECKING, deferring endpoint teardown to
xhci_free_virt_device().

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
Can returning -ENODEV here defer freeing endpoint stream_info to
xhci_free_dev(), where dma_free_coherent() is called with IRQs disabled?

Previously, xhci_check_bandwidth() freed remaining endpoint stream_info in
process context via xhci_check_bw_drop_ep_streams().  Skipping that leaves
any surviving stream_info to xhci_free_dev(), which holds
spin_lock_irqsave(&xhci->lock, ...) across xhci_free_virt_device().

On a bulk-streams device such as a UAS drive (more than 64 stream contexts,
exceeding MEDIUM_STREAM_ARRAY_SIZE), a disconnect racing with
usb_set_interface() reaches dma_free_coherent() in atomic context:

CPU0                              CPU1
usb_set_interface()
  /* holds usb_lock_device() */
                                  usb_disconnect()
                                    usb_set_device_state(
                                      udev, USB_STATE_NOTATTACHED)
                                    usb_lock_device(udev)  /* blocks */
  endpoint[i].streams =3D 0
  usb_hcd_alloc_bandwidth()
    xhci_check_bandwidth()
      return -ENODEV  /* stream_info left attached */
  usb_unlock_device(udev)
                                    usb_unbind_interface()
                                      /* streams =3D=3D 0, skips free */
                                    hub_free_dev()
                                      xhci_free_dev()
                                        spin_lock_irqsave(&xhci->lock, ...)
                                        xhci_free_virt_device()
                                          xhci_free_stream_info()
                                            xhci_free_stream_ctx()
                                              dma_free_coherent()
                                                <-- WARN_ON(irqs_disabled())

dma_free_attrs() triggers WARN_ON(irqs_disabled()) and may sleep (for
example via vunmap()), causing a sleep-in-atomic bug or deadlock on healthy
hosts during normal disconnect.

Freeing surviving stream_info before returning here, or releasing
xhci->lock before xhci_free_virt_device() in xhci_free_dev(), would avoid
calling dma_free_coherent() in atomic context.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211102753.2147=
3-1-henrytseng@qnap.com?part=3D1
