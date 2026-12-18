Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605301;
	b=jzz7xC/lSig6BluAM6IFodUUw2+xzcEWF1FqWld/DljG5qMj42YFxjXq1qnF/Jambt2e
	 iW2l/iBA0upHVmcLE7paMOirndC9hoC/LLV7uMw+zixlsDDYfRIf0adtA+tjDZlQeEi0A
	 gyHblOVYCDmifY8DPwT4FKNUMInpDGcu4zCXXkVqV9aF+yNYOF5qRXWvxLMpQtsqBYioi
	 1JmraOb4jMsDl4CIcqmBw2LEjQ2qVanG+ZKhFCiXCGQdBeaFpzJ5NyEtT2UElqDFdjv/1
	 w9iTyxjoaZLvCGSA4JLBsjh9X7CtUeBaOtn32kHya4Bdm596LI3+fC/hWB+6kkX1I5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605301;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qQDlV8jq1QwZxojgNthDoDZgJBRwS1ax1PXALK25D20=;
	b=znEVB1EeZe2CxWidxE5ppJBkpdDqTdWWouaFcpwDJXFb2MCiMM3Vkiy7xtysZkGHbq3H
	 gQUg9ZDAzagmdyCc0mpp+fD5529u3I2VVXvvCwSXqV0hGBiyNUjKPMP1jgcEbvjfDVR/0
	 NP/az1lHPxSQ90kglkEP7mb6rkIuKmOWqoOOH5MvfOBRR38g/69+IAqTlA94Bc1nxoAMH
	 RFaH6P/WbGgcznRZ2taCl26CAwiiXIZFuIbrKjJ79SQfXyH77sweqvq9hfZ+tZejk/Vrk
	 OpP5XLxX/skiabE9HXsdUEMHHlPXKn4wS4+NRtalvIR00fw5ZuxE989NMN26zcEuP/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nUr7YbnG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16A78606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 14:48:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nUr7YbnG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 841E51F000DB;
	Fri, 18 Dec 2026 14:48:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797605300;
	bh=qQDlV8jq1QwZxojgNthDoDZgJBRwS1ax1PXALK25D20=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=nUr7YbnG6+c8sDCPOwbD0kTkFt52UJvYvRVTicoTaXSYNc4Y205yYbKTDNM9txzqe
	 S4uwcK4kl++CQ5ERvPZxtHcTjaGDvEdF8UJvrNeguL8rUOE7D4VloBnsnEhBY9Dvds
	 pY3iejdDaoPb8l01h3Q1TXZtRLom1TYKs1kQ9893hKqG8gsp6IK5Vywt7CzB3LuTrN
	 8ErWiIjj1zFFB3Ov9MClWeF8GCKxlnXcw1mVU3zj1ZH8w19IN4KfmkTKSYhe/FnfO+
	 cWmwdPe2ppB5jUXBh/xlwiCoQdHEtSdPW2U39X91i5H2nHh/tg/gU/FhuXShCJoXRa
	 FtAlSE6UKwOyQ==
Message-ID: <sashiko-outbox-277961@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/7] xhci: sideband: support xHC controlled audio
 sideband endpoint handover
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathias Nyman" <mathias.nyman@linux.intel.com>, linux-usb@vger.kernel.org
In-Reply-To: <20261218142122.512612-6-mathias.nyman@linux.intel.com>
References: <20261218142122.512612-1-mathias.nyman@linux.intel.com>
 <20261218142122.512612-6-mathias.nyman@linux.intel.com>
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
Date: Fri, 18 Dec 2026 14:48:19 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] xhci: sideband: TOCTOU race across wait in
  sideband_set_ep_resource_sync()
- [Medium] xhci: sideband: xhci_sideband_unregister() frees res_id on
  failed removal
--

commit c7d43fa7e65b5828755c49ca0368dbfae93686ff
Author: Mathias Nyman <mathias.nyman@linux.intel.com>

xhci: sideband: support xHC controlled audio sideband endpoint handover

This commit adds endpoint handover for the XHCI_SIDEBAND_AUDIO sideband
type using a synchronous Set Extended Property command helper, and clears
remaining endpoint sideband pointers during xhci_sideband_unregister().

> diff --git a/drivers/usb/host/xhci-sideband.c b/drivers/usb/host/xhci-sid=
eband.c
> index fac6296092695..29e4e5517904d 100644
> --- a/drivers/usb/host/xhci-sideband.c
> +++ b/drivers/usb/host/xhci-sideband.c

[ ... ]

> +static int
> +sideband_set_ep_resource_sync(struct xhci_sideband *sb, unsigned int ep_=
index,
> +			      u32 res_id)

[ ... ]

> +	/* fail add if ep is already in sideband use, or uses streams */
> +	if (res_id) {
> +		if (ep->sideband)
> +			ret =3D -EBUSY;
> +		else if (ep->ep_state & EP_HAS_STREAMS)
> +			ret =3D -EINVAL;
> +	} else if (ep->sideband !=3D sb) {
> +		/* fail remove if endpoint isn't part of this sideband */
> +		ret =3D -ENODEV;
> +	}
> +
> +	if (ret)
> +		goto out_unlock;
> +
> +	ret =3D xhci_queue_set_ext_property(sb->xhci, cmd, sb->udev->slot_id,
> +					  ep_index + 1, PROP_ECI_AUDIO,
> +					  PROP_SUBTYPE_SET_RES, res_id);
> +	if (ret)
> +		goto out_unlock;
> +
> +	xhci_ring_cmd_db(sb->xhci);
> +	spin_unlock_irqrestore(&sb->xhci->lock, flags);
> +
> +	wait_for_completion(cmd->completion);
> +
> +	spin_lock_irqsave(&sb->xhci->lock, flags);
> +	ep =3D sideband_to_ep(sb, ep_index);
> +	if (!ep) {
> +		ret =3D -ENODEV;
> +		goto out_unlock;
> +	}
> +
> +	if (cmd->status !=3D COMP_SUCCESS) {
> +		ret =3D -EIO;
> +		goto out_unlock;
> +	}
> +
> +	ep->sideband =3D res_id ? sb : NULL;
> +	sb->eps[ep_index] =3D res_id ? ep : NULL;

[Severity: Medium]
Can sideband_set_ep_resource_sync() mark ep->sideband active on a disabled
or reset endpoint after dropping xhci->lock across wait_for_completion()?

Because sideband callers do not hold usb_lock_device(), a concurrent reset
in xhci_discover_or_reset_device() can disable the endpoint and free
ep->ring while ep->sideband is still NULL:

CPU0                                    CPU1
sideband_set_ep_resource_sync()
  spin_lock_irqsave(&xhci->lock)
  ep =3D sideband_to_ep(sb, ep_index)
  xhci_queue_set_ext_property(...)
  spin_unlock_irqrestore(&xhci->lock)
  wait_for_completion(...)
                                        xhci_discover_or_reset_device()
                                          ...
                                          if (ep->sideband) // NULL, skipped
                                          xhci_free_endpoint_ring(...)
  spin_lock_irqsave(&xhci->lock)
  ep =3D sideband_to_ep(sb, ep_index)     // vdev->sideband still set
  ep->sideband =3D sb;                    <-- active on freed/disabled ep
  sb->eps[ep_index] =3D ep;

Because xhci_discover_or_reset_device() leaves virt_dev->sideband intact,
sideband_to_ep() still succeeds after wakeup.  The sideband is then left
active on a disabled endpoint with a freed transfer ring and a missed
XHCI_SIDEBAND_XFER_RING_FREE notification.

A concurrent xhci_check_bandwidth() or xhci_alloc_streams() can likewise
drop the endpoint or enable streams during the wait, so ep->ring and stream
state should be re-checked after reacquiring xhci->lock.

Before queuing the command, the stream check also omits EP_GETTING_STREAMS,
and xhci_queue_set_ext_property() reads sb->udev->slot_id instead of the
validated ep->vdev->slot_id.

[ ... ]

> @@ -895,6 +994,14 @@ xhci_sideband_unregister(struct xhci_sideband *sb)
>  	__xhci_sideband_remove_interrupter(sb);
> =20
>  	spin_lock_irq(&xhci->lock);
> +
> +	/* clear endpoint sideband pointers for endpoints that failed removal */
> +	for (i =3D 0; i < EP_CTX_PER_DEV; i++) {
> +		ep =3D sideband_to_ep(sb, i);
> +		if (ep && ep->sideband =3D=3D sb)
> +			ep->sideband =3D NULL;
> +		sb->eps[i] =3D NULL;
> +	}
>  	vdev =3D sideband_to_vdev(sb);
>  	if (vdev)
>  		vdev->sideband =3D NULL;

[Severity: Medium]
Should xhci_sideband_unregister() keep res_id reserved in
xhci->sideband_res_ids.xa when __xhci_sideband_remove_endpoint() fails to
hand the endpoint back to xHCI?

For XHCI_SIDEBAND_AUDIO, __xhci_sideband_remove_endpoint() intentionally
leaves sb->eps[i] non-NULL on -ENOMEM or -EIO because the xHC hardware
still holds res_id assigned to that endpoint.

Unlike xhci_sideband_free_resource_id(), which returns -EBUSY while
sb->eps[i] is set, xhci_sideband_unregister() ignores the removal failure
and unconditionally erases res_id from xhci->sideband_res_ids.xa before
clearing ep->sideband here.

If the USB device remains attached, returning that hardware-busy res_id to
the host-wide pool lets another device or newly registered sideband
allocate the same res_id and collide in hardware.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218142122.5126=
12-1-mathias.nyman@linux.intel.com?part=3D5
