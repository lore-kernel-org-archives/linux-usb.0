Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606334;
	b=oIkmDHD1qgkz9JmTjE9V9OffrbY8P9P9lDPyaLvKGYizob462gqMxdlGr5dX66MSll2G
	 CMek3f6bEH+cyGoRX9mgbnUR5eJyfoGwBOmzj1DLN7RDYDulpgB5F8uI3+QQqbMfYFu2Y
	 0XZMrNTW6bMAr+HpwTtwsfYZ5Knv6M3v25FpjHX6/S59MEMwFPO3/NQ+ZanKYojOYsJz8
	 8BdSsJrp7NjXyHN/jLsTiW1J2S2LW/Lh+ZrNUmcp7mZRHPtZ7CYW4F436fsxkYPdUVWxx
	 bsBCNgs/iAqrNOKJrOkZAS3Pj3M3MJcp0ZwX/d2eWLnG6NY3X+6niiYXWWiwc4VEaOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606334;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+QVHT1kZ9QOH0KNaD1O2NOpAPlTqcy/S9br0yubm+3E=;
	b=dO+RpILGW6CFJsn5Wk+G0JmUx4D80bHpOp72KFKojhjjGluuQyaNEPelaIfhaHi9dUTX
	 eVMUIWoojMF9m6r9eNiFnG08QDHPPcdvsva/qlFurJKqwJ0xCgtwk55X3bhcKylu/hxb/
	 qVdJ5t4s91EEk4wplabQqHZiyc/Y4t3V7gOYzaRl7q1vtB/ukq1ZK55LK/6x6Fayy9w+F
	 vlMM7j4s/e5cxrn9A7VBuqZLVTQsTutHwe72ycoNI4eKF4wstZMusvIbUymzQfkEHuodl
	 B4MQT4iI9/YIG52yWf9v2yzPgi1S56dpV0mWvJpItG9W5E2MozfS0hKrLqm8eKEptbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=npr3+VPH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE7D5606A32E
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 15:05:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=npr3+VPH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56EDF1F000DB;
	Fri, 18 Dec 2026 15:05:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797606334;
	bh=+QVHT1kZ9QOH0KNaD1O2NOpAPlTqcy/S9br0yubm+3E=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=npr3+VPHMBPGFYT7711A3UOWft/zqotJJ1k/9QtEdgxxtuD571bECYZmSqdDAxAi7
	 bab9xzPwp7N/4oIc2Q8moeM1Eo678Wr+F+IiZdrc6G+YuqKTJq7KpptIL0OGuhEvAu
	 lTkTlZb1L4q7SzhHqmjw04KAOFWsp7ZQVq4cEkEL5lSA3fKC3F4qPuLvpxuoxzd7X1
	 mw2RKqWp24UYfL4hAvoeKoa1G31nZt5JusYtNnU3dI4ZoEHOKOhwSV9qa7CZBrJBLg
	 M88Jp6KUSU8uLiUvStFk8ZgJU1zvim7lenlmMBFGNnk16npVBWvW//4Kb69+eWiAzc
	 baTPX5hYHkr5g==
Message-ID: <sashiko-outbox-277981@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/7] xhci: sideband: add xhci_sideband_start_endpoint()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathias Nyman" <mathias.nyman@linux.intel.com>, linux-usb@vger.kernel.org
In-Reply-To: <20261218142122.512612-8-mathias.nyman@linux.intel.com>
References: <20261218142122.512612-1-mathias.nyman@linux.intel.com>
 <20261218142122.512612-8-mathias.nyman@linux.intel.com>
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
Date: Fri, 18 Dec 2026 15:05:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] xhci: sideband: missing ep state checks in
  xhci_sideband_start_endpoint()
- [Medium] xhci: sideband: missing xhc state checks in
  xhci_sideband_start_endpoint()
--

commit b6eb334fc14321802b8b1a72abc643eae1e897d3
Author: Peter Ujfalusi <peter.ujfalusi@linux.intel.com>

xhci: sideband: add xhci_sideband_start_endpoint()

This commit adds xhci_sideband_start_endpoint() so sideband clients can
ring the doorbell of a stopped endpoint and transition it back to the
running state.

> diff --git a/drivers/usb/host/xhci-sideband.c b/drivers/usb/host/xhci-sid=
eband.c
> index 52b4cf52afa01..0cbf05bbd07c6 100644
> --- a/drivers/usb/host/xhci-sideband.c
> +++ b/drivers/usb/host/xhci-sideband.c
> @@ -817,6 +817,42 @@ xhci_sideband_stop_endpoint(struct xhci_sideband *sb,

[ ... ]

> +int
> +xhci_sideband_start_endpoint(struct xhci_sideband *sb,
> +			     struct usb_host_endpoint *host_ep)
> +{
> +	struct xhci_virt_ep *ep;
> +	unsigned int ep_index;
> +
> +	/* the same locking as stopping the endpoint: sb->eps[] is sb->mutex's =
*/
> +	guard(mutex)(&sb->mutex);
> +
> +	ep_index =3D xhci_get_endpoint_index(&host_ep->desc);
> +
> +	guard(spinlock_irqsave)(&sb->xhci->lock);

[Severity: Medium]
Should this check xhc_state (XHCI_STATE_DYING | XHCI_STATE_HALTED) and
HCD_HW_ACCESSIBLE() before touching xhci->devs[] or ringing the doorbell?

Unlike other sideband helpers that go through queue_command(), this calls
sideband_to_ep() and xhci_ring_ep_doorbell() directly. During xhci_suspend(=
),
HCD_FLAG_HW_ACCESSIBLE is cleared while vdev and ep->sideband stay intact,
so ringing the doorbell does MMIO to a halted controller and returns 0.

Checking XHCI_STATE_HALTED before sideband_to_ep() is also needed because
xhci_resume() halts the host and then frees all virtual devices without
xhci->lock when resetting registers, which can otherwise race with
sideband_to_ep() and cause a use-after-free.

> +
> +	/* validate that xhci didn't free or reallocate vdev and its endpoint */
> +	ep =3D sideband_to_ep(sb, ep_index);
> +	if (!ep || ep->sideband !=3D sb)
> +		return -ENODEV;
> +
> +	xhci_ring_ep_doorbell(sb->xhci, sb->udev->slot_id, ep_index, 0);
> +
> +	return 0;

[Severity: Medium]
Can xhci_sideband_start_endpoint() return 0 here without actually starting
the endpoint?

Unlike sideband_stop_endpoint_sync(), this does not check ep->ring or
GET_EP_CTX_STATE(ctx) in vdev->out_ctx. xhci_discover_or_reset_device()
frees ep->ring and disables the endpoint without clearing ep->sideband,
and the xHC ignores doorbells on disabled, halted, or errored endpoints.

In addition, xhci_ring_ep_doorbell() returns void and silently skips the
doorbell write whenever ep->ep_state has EP_STOP_CMD_PENDING,
SET_DEQ_PENDING, EP_HALTED, EP_CLEARING_TT, or EP_DROP_PENDING set. In
either case the caller gets 0 while the sideband stream stays stalled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218142122.5126=
12-1-mathias.nyman@linux.intel.com?part=3D7
