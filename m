Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087795;
	b=BklrZD3Wj0R/mj7ZTXyb4AwxsKdaKHBnBLF/D2bgCrFq2g1OQ0JcA0l1w4HhN4R+TjPK
	 MkmpoVm8cYnceIcO3/zaMnftke3h9qE+Qoiry32SVF03LVh5ImCaX9h3ScjSqOqzz/YNz
	 QrvFKDUxBKqfCgkWjRuDqjY8QSbzYxP+kPSyPBEEcEeat1Cv6evSg4IH7T7FP1c6hjfhy
	 kRB8wwpS7MAH7DxAo9dIUrqpURcBNBwYCeVYwaLHrvgq4CR3jhDii9aOp/nKXWhTrkB6K
	 st1BAPMqtlVp7vam/z9ALLJgC6b3ePCETGfHq5TiWPbWp7pntyn7/QTf2LShA5tEpTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087795;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RVpdB/nadEs20xwMysqbcRt24fzV6ymrMwTp03M+pEc=;
	b=lM4kGDySgAP3QYIZN4QvO1T7tfMpAOsWbRB/5C11ghNA4xyP7e4KxpoinPWRf3sgRmKl
	 n1tvW/8u0XTKJ9o5/5s8J0Gq+nOCsDGaTAMiSiqtfF4jmEQLBUk/zYc6aq4qSwiHGR2hP
	 Asmfzjz0DLxFl6rDJEpVl7LdtaH0K7TeZwXXY5Zg7y6brGuuzSUVc6gv0RHFGXD06ezgc
	 3FZxJ69vDp5iZYvUzZApxJWuJ38TV5p8OluZMPEPctVsWezgb3WradkHlmCdkHs4YH2Lf
	 8VdgOVdxQubJjquqCSIhcIob3Gkvr2o9xlgmihaG7PbjkHtkSdYegvM5f0LqY6nrDCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FgxUd7n+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3D17606A334
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 15:03:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FgxUd7n+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73D671F01565;
	Sat, 12 Dec 2026 15:03:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797087794;
	bh=RVpdB/nadEs20xwMysqbcRt24fzV6ymrMwTp03M+pEc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FgxUd7n+XOEgM640RlReOakpUnzi7s2LcJW3Kx/YLh7zdfOEzEZOffajB7BRyop1Q
	 H13ZBZB//Z8hI+62i25U8G9g2qhh3sWM/S6DZP6yNdpFDIWyxpSgeU9bztUTPpOpkK
	 o8N0LI71sHfmuihPmAr3VDrUqZgK26syr52/lK7UEtNJPckF1e0WIbV54lpiXjWGtS
	 lkzcqRUf/YSdeW3vstCtYDZjOoV7h1fvJozvwa3PfUXUlytyoHeUI3n+ekc1UO5PBl
	 3noJGbHunYfT2YGLukuNZptTGL6QYuZjAC/cY25qTw/tlKM0babzDUAmBTTfH7QH24
	 0FMi5QYZZ9/+w==
Message-ID: <sashiko-outbox-265694@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 6/6] usb: gadget: gadgetfs: avoid writing through
 the const setup pointer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jing Lin" <kayano050408@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261212-gadgetfs-ep0-v11-6-a3b194680dd5@gmail.com>
References: <20261212-gadgetfs-ep0-v11-0-a3b194680dd5@gmail.com>
 <20261212-gadgetfs-ep0-v11-6-a3b194680dd5@gmail.com>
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
Date: Sat, 12 Dec 2026 15:03:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: gadget: gadgetfs: ep0_process_pending_setup() drops
  setup after OUT error
--

commit a3b68df09caf70e72ef90eb61fbab601d52d2501
Author: Jing Lin <kayano050408@gmail.com>

usb: gadget: gadgetfs: avoid writing through the const setup pointer

This commit stops gadgetfs_do_setup() from casting away const on
ctrl->wLength to clamp oversized control-IN requests, and instead writes
the clamped w_length directly to event->u.setup.wLength.

> diff --git a/drivers/usb/gadget/legacy/inode.c b/drivers/usb/gadget/legac=
y/inode.c
> index e0657b3957fa5..54de4438861ae 100644
> --- a/drivers/usb/gadget/legacy/inode.c
> +++ b/drivers/usb/gadget/legacy/inode.c
> @@ -1664,10 +1664,6 @@ gadgetfs_do_setup(struct dev_data *dev, const stru=
ct usb_ctrlrequest *ctrl,
> =20
>  	if (w_length > RBUF_SIZE) {
>  		if (ctrl->bRequestType & USB_DIR_IN) {
> -			/* Cast away the const, we are going to overwrite on purpose. */
> -			__le16 *temp =3D (__le16 *)&ctrl->wLength;
> -
> -			*temp =3D cpu_to_le16(RBUF_SIZE);
>  			w_length =3D RBUF_SIZE;
>  		} else {
>  			return value;

[Severity: Medium]
Can ep0_process_pending_setup(), introduced earlier in this series in
commit "usb: gadget: gadgetfs: NAK new setups until control-OUT data is
read", permanently drop a deferred SETUP packet when an active delegated
control-OUT transfer fails?

If userspace consumes the GADGETFS_SETUP event before the OUT data stage
completes, dev->state moves to STATE_DEV_SETUP.  If a new SETUP arrives
while the OUT request is still queued and that OUT request then completes
with an error, ep0_complete() calls ep0_process_pending_setup() while
dev->state is still STATE_DEV_SETUP:

userspace                         <hardirq>
---------                         ---------
                                  gadgetfs_setup() (SETUP #1 OUT)
                                    setup_out_pending =3D 1
                                    ep0_req_queued =3D 1
ep0_read()
  consumes GADGETFS_SETUP
  dev->state =3D STATE_DEV_SETUP
                                  gadgetfs_setup() (SETUP #2)
                                    pending_setup =3D *ctrl
                                    setup_pending =3D 1
                                  ep0_complete() (req->status !=3D 0)
                                    setup_out_error =3D 1
                                    ep0_req_queued =3D 0
                                    ep0_process_pending_setup()
                                      setup_pending =3D 0
                                      dev->state =3D=3D STATE_DEV_SETUP
                                        <-- breaks, SETUP #2 dropped

drivers/usb/gadget/legacy/inode.c:ep0_process_pending_setup() {
    ...
	while (dev->setup_pending && !dev->ep0_req_queued &&
	       !(dev->setup_out_ready && !dev->setup_out_error) &&
	       !dev->setup_out_copying) {
		...
		dev->setup_pending =3D 0;
		if (dev->state !=3D STATE_DEV_CONNECTED &&
		    dev->state !=3D STATE_DEV_UNCONNECTED)
			break;
    ...
}

Because dev->setup_pending is cleared before breaking out and the
setup_out_error path in ep0_read() does not replay pending setups, SETUP #2
is silently lost with no response or EP0 stall, hanging the host's control
transfer until timeout.  Allowing STATE_DEV_SETUP in
ep0_process_pending_setup() would let gadgetfs_do_setup() handle it, as
gadgetfs_do_setup() already aborts an active STATE_DEV_SETUP transfer and
transitions back to STATE_DEV_CONNECTED.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-gadgetfs-e=
p0-v11-0-a3b194680dd5@gmail.com?part=3D6
