Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798003699;
	b=rhE+SEs60UccdDDjmHxlSqAC1ki7Z1hmp+zOcCwPN1YT9DhBVvRlHmyG+XubszEQm6BM
	 3vokx8rLOBQO9WbhvVO+3AQTPj1NMQbvQPx03ZjgE0d4uG9m30eko6sIH31Ke7HX3II2+
	 fC6S1ziQAFHzeWIVHJM2w0EWYXUQNKjnCrRXL0Vq6fwRLGl3lHNLwFRe2r+2rAQotH3I3
	 6kELpaf7v94kNlAPlssYcI8vZNLgnx6tiGjJABCVJRiCWekX3h8HHGPjtfiR1S8O/zY88
	 lSKUnyI2PmZjtdEZJDRqpc4KDlvwSh/+JJIA9FR0y1AR/ItoO/Ld9w/Kg6u3Oc+IwJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798003699;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yZrKHXXcE8P9s/qdMM+lz/yMX7y2SUdZ94gzi2+/H1M=;
	b=aAoILYsvZ3ZDb4NGC69IhZbI4hdP7IVYm0DB5vSOF82kpNIe3ys2LyGt6F6f54zB8GuM
	 Agwd3DrfAGw1oelggeIOxJKe6ZMADqR91unD7FSRjFPfYq2ZIoZMKqXhCi5qmGbjgW/hR
	 imb/BwwmP7lUFzXq18vWF+gTJbpIU2+0rm/U9IUcx3sSxXIRGpc/GsyS5/53+i90/mvtO
	 m8YPPy16jsm6joijS11hd0WCO+MLmFYacAvxWLAWA96c300LjBdXy/kcGds0Mr5OCB8pj
	 JHtOMHeHTtfaU1vX/aVkGB4HFwzQ3JHbBiz6t1f0k6ltlHRS2cNFl/e28LeK6Ai8+4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lUARch9p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DA9B606A31A
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 05:28:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lUARch9p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF8861F000D9;
	Wed, 23 Dec 2026 05:28:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798003698;
	bh=yZrKHXXcE8P9s/qdMM+lz/yMX7y2SUdZ94gzi2+/H1M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lUARch9pPVrQrE68wiJMzYcZylKF9e1hXRT5OSNSb7s2TK/pjZOzfak6YeIfA83K0
	 2Y6/ZvBFb1d/YE6rfDvsaxpl35tNIKfgGWt1z/oUtPnfkKFRLscnzZkeJ5mnoN/Fsv
	 Ue08lr3nVQGF+sMVaiGKFejvdmsYfB5ooUZZ6r5nREd/kV+JNoyho7BeyEoMxp8Rj7
	 XMDBcS/XlxIbSmHskMu3UdIEYDhTdkhrxuxUaq5QqHfS0nkLba6WVxf2DIiMxVqCR9
	 ue1FxB2UH2ESOOYqOyGO0xlDS1x/mzwPD5gORVRvzYjC+6om6Q1LN/19Xy0iyKcAUv
	 Jpi/+tUtvAuEg==
Message-ID: <sashiko-outbox-285572@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] USB: serial: garmin_gps: bound the receive packet queue
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261223051725.632391-1-shawnq1@163.com>
References: <20261223051725.632391-1-shawnq1@163.com>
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
Date: Wed, 23 Dec 2026 05:28:18 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] USB: serial: garmin_gps: silent drops in pkt_add() break bulk
  transfers
- [Low] USB: serial: garmin_gps: pkt_add() allocates and copies before
  queue check
--

commit a04b46672ccd488939cc2b7452e5e4b60a3dbc60
Author: Shawn Shao <shawnq1@163.com>

USB: serial: garmin_gps: bound the receive packet queue

This commit tracks the number of queued receive packets in struct
garmin_data and drops new packets in pkt_add() once 64 entries are queued.

> diff --git a/drivers/usb/serial/garmin_gps.c b/drivers/usb/serial/garmin_=
gps.c
> index f1e69eca26018..959416176d390 100644
> --- a/drivers/usb/serial/garmin_gps.c
> +++ b/drivers/usb/serial/garmin_gps.c
> @@ -52,6 +52,9 @@ static int initial_mode =3D 1;
>  /*  max. possible size of a packet with worst case stuffing */
>  #define MAX_SERIAL_PKT_SIZ_STUFFED (MAX_SERIAL_PKT_SIZ + 256)
> =20
> +/* Bound packets queued when the tty side cannot drain incoming data. */
> +#define GARMIN_MAX_QUEUED_PACKETS 64

[Severity: High]
Will silently dropping incoming packets at 64 entries break normal bulk-IN
transfers?

In the default MODE_GARMIN_SERIAL mode, gsp_send() sends one packet at a
time and waits for a userspace ACK before popping the next, so
FLAGS_THROTTLED stays clear while garmin_read_bulk_callback() keeps
resubmitting port->read_urb at full bus speed.

Because garmin_device leaves bulk_in_size at 0, each bulk-IN URB is sized to
wMaxPacketSize (64 bytes on full-speed devices), capping the queue at 4 KiB.
Garmin USB bulk transfers have no retransmission, so dropping URBs loses
records or the transfer-complete packet during routine downloads.

Worse, gsp_send() reassembles multi-URB packets across pkt_pop() calls using
outbuffer and outsize.  Dropping a continuation URB leaves outsize non-zero,
concatenating the next surviving packet onto the truncated fragment, and
pkt_clear() on later commands or aborts does not reset outsize.

In MODE_NATIVE, garmin_unthrottle() also restarts port->read_urb while
garmin_flush_queue() drains one packet per jiffy, overrunning the cap and
dropping stream chunks.  Pausing port->read_urb resubmission at a high-water
mark and resuming from pkt_pop() would bound memory without packet loss.

[ ... ]

> @@ -272,10 +276,18 @@ static int pkt_add(struct garmin_data *garmin_data_=
p,
>  		memcpy(pkt->data, data, data_length);
> =20
>  		spin_lock_irqsave(&garmin_data_p->lock, flags);
> +		if (garmin_data_p->pkt_count >=3D GARMIN_MAX_QUEUED_PACKETS) {
> +			spin_unlock_irqrestore(&garmin_data_p->lock, flags);
> +			kfree(pkt);
> +			dev_dbg(&garmin_data_p->port->dev,
> +				"packet queue full, dropping packet\n");
> +			return 0;
> +		}

[Severity: Low]
Should pkt_add() check pkt_count before calling kmalloc_flex() and memcpy()?

Both garmin_read_bulk_callback() and garmin_read_int_callback() keep
resubmitting URBs while the queue is full, so every dropped packet does a
GFP_ATOMIC allocation, copy, lock, and kfree().  An early READ_ONCE() check
paired with WRITE_ONCE() under the lock would avoid that churn.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223051725.6323=
91-1-shawnq1@163.com?part=3D1
