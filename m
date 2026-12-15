Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354440;
	b=ZPrlmScuS3wm9P8h4W83nVQC0hUtTRdNjOSFb3YKG4OatSQiCQ7juQQTPgXt7E+I5PQm
	 EQwyRG7iAXVVME5yw1SsvZajs9sfkRKGa3CJrGaR0MTRCBWkXN6h0cQQ6WDKKoQJY1Q98
	 qWMAV1gbPtib59NMpkpsTXSKriLZ+8KVoCwwipGlSQhlCCqEHSf3OckBU85tIBMguuAPr
	 wKSikWkq7Z3nZHZkL/tm+JNJ9Cgv21IZ8r7uD9uvlLs9hL7Lojzs/oe6MeKenSsD7L4rK
	 31enzVVoAogRLmJFMxP2zNonxIbRWevrp9+mlxAnjJGJZsq0ai3LQgVrR11P0XIzbXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354440;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BhDi+3THKxbB/oAJDuQaf0f8IgF37AWWlBw+D7sDIeg=;
	b=AzGPpxEAzOvetfLTgLAY7uws8wEEoQ+ZFH9UaKiYoNyRZJK5wYI42yfVoziURBPpg3z4
	 2WMspPc0hbQZdqlekRPq+62hMa67PVBw/BZaLN/mN3V2a070dji4C7pXHKFE1x0GFf/WP
	 bV1IsoV1VTe4tqvepXB1wOnnsDUK+in27QBl/hQnXlJvcsZGp4rpOZAyq4ic2b35wa4hO
	 2tE3UGJnoUxsX6z8ptVj8/bQia4nSxzDwnjq3qRfMavt7uOSqZh4Nm/2HbMZhuavLMTCt
	 KqAULdwJZdIRnGbaQ16WL5/AfA0Io4ZrkztDdKfeXWELFjU+fRHda3kQXzkzA4JI18Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ActmWuLv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BC6F606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 17:07:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ActmWuLv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A8531F00936;
	Tue, 15 Dec 2026 17:07:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797354439;
	bh=BhDi+3THKxbB/oAJDuQaf0f8IgF37AWWlBw+D7sDIeg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ActmWuLvPQaJ1R9uF7c9FE0NjLRM2p0AXxIZDuyoX/bKTsKT/Jj/VyvPhBwZGKEE7
	 iG+nZoolEkvkDbBanO5465xe/428IwuGq8E3TrzVDq+R6SheXVvu1xa2mlJo8DEYFb
	 7elrk1h5hZ4H0++Hylj3HhrwXCGlc+fXTBq3d6EvoFtAJUx9MKedxd4pUoroyq0rdU
	 FkvVOVVxymYNW7Ap4oSsAhChGLY5IF1Uhzzn4KjsAX125mgwefZY9ibYZ0KGAZdqR4
	 GNyEvDAlO7l7Ju2q42NO2j53/30VSGCk67udPQ/g/2LW0Nt18GXWpnSlwi06z91lll
	 0gcut/jG/ef7g==
Message-ID: <sashiko-outbox-271133@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: dwc3: gadget: clarify event buffer handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mahendra Reddy Cheemalamarri" <mahendrareddy0435@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261215170053.276787-1-mahendrareddy0435@gmail.com>
References: <20261215170053.276787-1-mahendrareddy0435@gmail.com>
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
Date: Tue, 15 Dec 2026 17:07:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: dwc3: gadget: inaccurate event size and ring-wrap comment
--

commit cd91137cfbc9e9c09cfdbdc61000870dc0e859e9
Author: Mahendra Reddy Cheemalamarri <mahendrareddy0435@gmail.com>

usb: dwc3: gadget: clarify event buffer handling

This commit replaces a comment in dwc3_process_event_buf() to describe
4-byte event processing and ring wrapping, and uses sizeof(event.raw)
instead of the literal 4 when updating evt->lpos and left.

> diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
> index 9164698fffd8a..85d65f9d0df2a 100644
> --- a/drivers/usb/dwc3/gadget.c
> +++ b/drivers/usb/dwc3/gadget.c
> @@ -4666,16 +4666,13 @@ static irqreturn_t dwc3_process_event_buf(struct =
dwc3_event_buffer *evt)
>  		dwc3_process_event_entry(dwc, &event);
> =20
>  		/*
> -		 * FIXME we wrap around correctly to the next entry as
> -		 * almost all entries are 4 bytes in size. There is one
> -		 * entry which has 12 bytes which is a regular entry
> -		 * followed by 8 bytes data. ATM I don't know how
> -		 * things are organized if we get next to the a
> -		 * boundary so I worry about that once we try to handle
> -		 * that.
> +		 * Gadget events are 4-byte words. This driver does not use
> +		 * Event Data TRBs, which produce 12-byte event records.
> +		 * dwc3_check_event_buf() handles copying data across the ring
> +		 * boundary before this loop processes it.
>  		 */

[Severity: Low]
Are the new comment and commit message accurate about what produces 12-byte
events and how ring wrapping works?

Event Data TRBs are an xHCI host-mode feature and do not exist in DWC3
gadget mode.  The 12-byte gadget event is VndrDevTstRcved, avoided only
because dwc3_gadget_enable_irq() does not set DWC3_DEVTEN_VNDRDEVTSTRCVEDEN
in DWC3_DEVTEN.

Misattributing the 12-byte event could mislead someone into enabling
DWC3_DEVTEN_VNDRDEVTSTRCVEDEN without 12-byte handling, causing the 8-byte
payload to be parsed as two spurious 4-byte events.

Also, dwc3_check_event_buf() mirrors bytes into evt->cache at their
circular ring offsets rather than linearizing wrapped records.  4-byte
events never straddle the end of evt->cache only because evt->length (4096)
and evt->lpos are 4-byte aligned, whereas a 12-byte event still could.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215170053.2767=
87-1-mahendrareddy0435@gmail.com?part=3D1
