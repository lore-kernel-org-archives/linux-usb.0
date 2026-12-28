Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798458788;
	b=XZECDY04/bA0p/F+B1iz1z/egfl9smA3a51CbvY0vbvZabjCtvcOJspNoEHP5U/vcu+r
	 ODIaRRgu/sttoF5syBe4RZ0slE3q6rP8GlqVEI1frl18LyoyHkEIvXWarcLxDK7iXNHZP
	 c5Sm2gc+RnJtmPEchWMbs3fyzXf4TTamfu6rz6+qJLur+26jXiTPFeV/SSkiQqRoAHp7+
	 +yNOvG0o5f0KNtTWlvTjNUQPkn86N8tUGz0QGE7f6pdNct424UJv6l3WLad9qg8CRst2l
	 HBJ+Xld33dGviPl2rwsxlsGUY3Akvydle8fdJPYiuq4o7NIGv52a/30uL1tgTRnFaeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798458788;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fe3SZIk1KoOkVkNzJ4Be84QGszQB0cWfYD2mfmZamv8=;
	b=HKEl/Va9wWYcSK9JQIIxUJDQvnPeHBBH3PGFz5lC7oF4O/+rZUr59Egi3FJ0yV+7wFsK
	 T1afpGYfaKKjgVfkmvSVSs6tpcIjFDohtqe9N961wNKTRVPt+ZSg0TCwB1Es/JAMWtZDB
	 CKmS+Saq8qVsBEAMf0ZUJjI5fwRcMNd+mdvNvyVG4BNP3lNBe+BvqFrECqZKeDTLLcqhd
	 yHVqRDpl9qJMvNoB2gLb1NRminNkb0Kj5ETb5UaVC77p6uMwZPig5SDlUXyAPqf/SdtRw
	 aJGbcjgZ+sbsCZHmAF3oca7EFxK1wFHYvqjygkMgrNUVen2vYDQ6I2eFHkl8tS0jLjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zvgpcuoy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 624DC606A31F
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 11:53:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zvgpcuoy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8D301F000D9;
	Mon, 28 Dec 2026 11:53:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798458788;
	bh=fe3SZIk1KoOkVkNzJ4Be84QGszQB0cWfYD2mfmZamv8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZvgpcuoyybVzKr6RsA38newWYXq/RGQfw9cf3EDsJdi+wmOh0foHAyHpPj1I8ElnU
	 61bZPEufloKjL/bAb63+6m9SO//s0/cyeFtTJ7nAD1CUwQ54os7kmeYPmIU55JZ7of
	 kJReEprZNvaLL5kEHfZpLtrHFeyLBLMSNmqCKPDE6R+cpp1OTUuOEgaa9ym3YdRAXi
	 tAwgFil32F4WqIs1f+CvNCJEgzfQZY0B8LcoRbWxq8q0tXTFoNbALePXllIp6MkIm/
	 LEyBdZkLAG0BFoAuBDOrykqP9IsbuwMssXGI+KNi9nA1KlEx22HG7U72dKCW/9Thkq
	 6PfOUtXbGK0FA==
Message-ID: <sashiko-outbox-290341@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 3/5] usb: gadget: gadgetfs: NAK new setups while ep0
 buffer is in use
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jing Lin" <kayano050408@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261228-gadgetfs-ep0-v13-3-f8b718b57bc1@gmail.com>
References: <20261228-gadgetfs-ep0-v13-0-f8b718b57bc1@gmail.com>
 <20261228-gadgetfs-ep0-v13-3-f8b718b57bc1@gmail.com>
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
Date: Mon, 28 Dec 2026 11:53:07 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: gadget: gadgetfs: ep0_zlp_defer_replay hangs
  pending_setup
- [Medium] usb: gadget: gadgetfs: zero-len ep0_write() status_req UAF on
  cdns2
--

commit 2a33d59468e628028fe7267f825a845d2eab8102
Author: Jing Lin <kayano050408@gmail.com>

usb: gadget: gadgetfs: NAK new setups while ep0 buffer is in use

This commit defers incoming SETUP packets in dev->pending_setup while ep0
is busy or userspace is copying to or from dev->rbuf, and replays them
once ep0 becomes idle.

> diff --git a/drivers/usb/gadget/legacy/inode.c b/drivers/usb/gadget/legac=
y/inode.c
> index ccde611779be1..34c653bd35faf 100644
> --- a/drivers/usb/gadget/legacy/inode.c
> +++ b/drivers/usb/gadget/legacy/inode.c

[ ... ]

> @@ -1017,8 +1052,10 @@ static void ep0_status_complete(struct usb_ep *ep,=
 struct usb_request *req)
>  	spin_lock_irqsave(&dev->lock, flags);
>  	dev->ep0_zlp_seq++;
>  	dev->ep0_zlp_queued =3D 0;
> +	dev->ep0_zlp_defer_replay =3D 0;
>  	if (dev->state =3D=3D STATE_DEV_UNBOUND)
>  		wake_up(&dev->wait);
> +	schedule_ep0_replay(dev);
>  	spin_unlock_irqrestore(&dev->lock, flags);
>  }

[Severity: Medium]
Can a stale ep0_status_complete() callback clear dev->ep0_zlp_queued while
dev->status_req is actively queued on cdns2, leading to a use-after-free in
gadgetfs_unbind()?

On cdns2, cdns2_gadget_ep0_queue() handles CDNS2_STATUS_STAGE on the bus
immediately and defers req->complete() to pending_status_wq without linking
dev->status_req onto pep->pending_list.  Because neither gadgetfs_setup()
nor the len =3D=3D 0 path in ep0_write() checks dev->ep0_zlp_queued, a 0-by=
te
control-IN response can re-submit dev->status_req for CDNS2_DATA_STAGE
before pending_status_wq runs:

CPU0                              kworker (cdns2 pending_status_wq)
queue_ep0_status() [SET_CONFIG]
  dev->ep0_zlp_queued =3D 1
  cdns2_gadget_ep0_queue()
    queue_work(pending_status_wq)
gadgetfs_setup() [3-stage IN]
  delegates to userspace
ep0_write(..., len=3D0)
  queue_ep0_status()
    cdns2_gadget_ep0_queue()
      links status_req on pending_list
                                  __pending_setup_status_handler()
                                    ep0_status_complete()
                                      dev->ep0_zlp_queued =3D 0
gadgetfs_unbind()
  sees !dev->ep0_zlp_queued
  skips usb_ep_dequeue()
  usb_ep_free_request(status_req) <-- use-after-free on pending_list

Neither cdns2_gadget_pullup(0) nor cdns2_gadget_udc_stop() drains ep0
pep->pending_list, so freeing dev->status_req leaves a dangling entry in
the UDC.  Routing 0-length 3-stage control-IN responses in ep0_write()
through dev->req instead of dev->status_req would avoid reusing status_req
for data-stage transfers.

[ ... ]

> @@ -1103,6 +1142,18 @@ static int queue_ep0_status(struct dev_data *dev, =
unsigned long *flags)
>  		 */
>  		dev->ep0_zlp_queued =3D 1;
>  	}
> +	if (dev->ep0_zlp_queued) {
> +		/*
> +		 * Do not immediately replay a SETUP that arrived while
> +		 * submitting dev->status_req while it is still queued on ep0;
> +		 * let ep0_status_complete() schedule replay once it finishes.
> +		 */
> +		if (dev->setup_pending)
> +			dev->ep0_zlp_defer_replay =3D 1;
> +	} else {
> +		dev->ep0_zlp_defer_replay =3D 0;
> +		ep0_replay_pending_setup(dev, flags);
> +	}
>  	return ret;
>  }

[Severity: Medium]
Does setting dev->ep0_zlp_defer_replay here permanently stall replay of
dev->pending_setup on UDCs that never call req->complete() for 0-length ep0
status requests?

As queue_ep0_status() notes above, UDC drivers such as mtu3, bdc, and
at91_udc complete the status stage inside usb_ep_queue() and return 0
without ever invoking ep0_status_complete().  If the host sends the next
SETUP packet after the hardware status ACK goes out but before
queue_ep0_status() reacquires dev->lock:

CPU0                              <hardirq>
queue_ep0_status()
  dev->ep0_submitting =3D 1
  dev->ep0_zlp_queued =3D 1
  spin_unlock_irqrestore()
  usb_ep_queue() [status ACK sent]
                                  gadgetfs_setup()
                                    sees dev->ep0_submitting
                                    dev->pending_setup =3D *ctrl
                                    dev->setup_pending =3D 1
  spin_lock_irqsave()
  dev->ep0_zlp_queued still 1
  dev->ep0_zlp_defer_replay =3D 1   <-- ep0_status_complete() never runs

Because both schedule_ep0_replay() and ep0_replay_pending_setup() require
!dev->ep0_zlp_defer_replay and ep0_status_complete() never executes on
these UDCs, dev->pending_setup is never replayed and ep0 keeps NAKing the
host until timeout or disconnect.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-gadgetfs-e=
p0-v13-0-f8b718b57bc1@gmail.com?part=3D3
