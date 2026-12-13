Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797170810;
	b=sWo9Mz05ReHKsCWDlhKCW3zcGw6nZklBsyaeyGwoDt36mlvFSFhmPAh6BKpZEOJjnk/R
	 Jglx6zSb9QY2FxXSpPT26SfIZeDCQjlnzPUf780UXd5Jq77E514fjnqCPTxXUT552+imt
	 IjL/5hsDDI4UjW0VOm1E7FSFSkLqeiBH+IcXi0Xu0witqEEZxLDjl0hF07gHofb+hH7ZU
	 wvWdaNCeu2a/YXLUXugsgEOMn9PV1xdlh2JqrKbdzC6jzeQxH/aG1kN2B+VMcMenjiQxB
	 2WCt0G7KdCld7GGT/sRUI/Fq1g7Fb+3PtI2Mmbo1lnLNgFLrm+zXJaJp+B0PMVvM0gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797170810;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LHVPNNVBOrXVwI3vP107UbKUwi+QtMM50g8zt6HV9H4=;
	b=FPUAuilQ+7ufnYlbsJgaYnEnSvI+mIDcomnhw0xjq3Nt5fYsNMsq4bYJK/z6ye6OScG4
	 yRFx6TH+NnumfRXe1eGO+3Wjc3Wh0fDDIcK08fwVR7Olxg2HYS0oVhXqk5fvk7yPOXjCD
	 1Tvv3EjhklFRxO0QHBxEf+/7NzXdnJrxNz7mYS7r9t8USw4J+Vj7HTNXIaN6EhpUm/hp2
	 PUm0c8beOz4HpfQjMDAWF57xYZTujK7/xWKVyTFFw6cMDKRibv9Z2Em8UEdc9LsqvTBqe
	 VTmL6kiT3N60HiLO7iqINdwuCQdv6XTBKcPIRDkPmmRCm5zqk+DF7bxNNTk6qaoy6Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A8oGVHG4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4339606A327
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 14:06:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A8oGVHG4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C03F1F01562;
	Sun, 13 Dec 2026 14:06:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797170809;
	bh=LHVPNNVBOrXVwI3vP107UbKUwi+QtMM50g8zt6HV9H4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A8oGVHG4fcyRkZdG57cBmorAbF3RdxNzFp/8fwKW+VIZXQpq577Kam/Ltfi+vM8Qn
	 AAvo0zpv63njLOc1/g1u4iYGU/WcwVCERuQqvzDESaTWU7yNR2cYrICkL1sEv5GJif
	 6EYqkXF8nuUgAbiM0oBxRa196gLoK5ogkZQvzOmSHQ2z9j4pmGsxAHw4QNvPCX9PiL
	 gUuzU/PwB5kIAiDn4JBnIqmMnl6QS8HlvU03933UvU6e2HzrTT6UgADm4dNVJmtUVH
	 nRdtKv/8brU3VbO/L8fpRtKf41e8L4dfK1mSTR93QeAtj2gkTe/Jl1PJxxjv4i5xGs
	 L3lDMKgQP7ifg==
Message-ID: <sashiko-outbox-266845@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net: usb: sr9800: reject endpoints with maxpacket
 <= 1 to avoid divide-by-zero
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zizhen Liu" <pointerliu@126.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261212140547.1554861-1-pointerliu@126.com>
References: <20261212140547.1554861-1-pointerliu@126.com>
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
Date: Sun, 13 Dec 2026 14:06:49 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] net: usb: sr9800: missing Signed-off-by trailer in commit
  message
- [Medium] net: usb: sr9800: sr_tx_fixup() works around wrong modulo
  divisor
--

commit def376e5c4419b495d1bf6f6e2b3c6e3dd683232
Author: Zizhen Liu <pointerliu@126.com>

> net: usb: sr9800: reject endpoints with maxpacket <=3D 1 to avoid divide-=
by-zero
>
> sr9800 requires the bulk OUT endpoint maximum packet size to be at least
> 2 bytes because sr_tx_fixup() computes padding modulo (dev->maxpacket - 1=
).
>
> Currently, usbnet_probe() only rejects bulk endpoints with maxpacket =3D=
=3D 0,
> and sr9800_bind() performs no lower-bound check on the bulk OUT endpoint
> packet size. A malformed or emulated USB device advertising
> wMaxPacketSize =3D=3D 1 passes probe and triggers a divide-by-zero error
> (#DE) in sr_tx_fixup() on the first transmitted frame.
>
> Reject bulk OUT endpoints with usb_maxpacket() <=3D 1 with -ENODEV in
> sr9800_bind(), and add a defensive guard in sr_tx_fixup().
>
> Discovered by an LLM-driven Linux kernel vulnerability discovery tool
> developed for academic research, and verified in QEMU on mainline v7.4-rc=
6.
>
> Fixes: 19a38d8e0aa3 ("USB2NET : SR9800 : One chip USB2.0 USB2NET SR9800 D=
evice Driver Support")
> Cc: stable@vger.kernel.org
> Zizhen Liu <pointerliu@126.com>

[Severity: High]
The final trailer is missing the required Signed-off-by: prefix and should
be:

  Signed-off-by: Zizhen Liu <pointerliu@126.com>

> diff --git a/drivers/net/usb/sr9800.c b/drivers/net/usb/sr9800.c
> index 6fd33a5b2279c..86ae38adc0ead 100644
> --- a/drivers/net/usb/sr9800.c
> +++ b/drivers/net/usb/sr9800.c
> @@ -117,6 +117,11 @@ static struct sk_buff *sr_tx_fixup(struct usbnet *de=
v, struct sk_buff *skb,
>  	int padlen;
>  	void *ptr;
> =20
> +	if (unlikely(dev->maxpacket <=3D 1)) {
> +		dev_kfree_skb_any(skb);
> +		return NULL;
> +	}
> +
>  	padlen =3D ((skb->len + 4) % (dev->maxpacket - 1)) ? 0 : 4;
> =20
>  	if ((!skb_cloned(skb)) && ((headroom + tailroom) >=3D (4 + padlen))) {
> @@ -718,6 +723,11 @@ static int sr9800_bind(struct usbnet *dev, struct us=
b_interface *intf)
>  	if (ret)
>  		goto out;
> =20
> +	if (usb_maxpacket(dev->udev, dev->out) <=3D 1) {
> +		ret =3D -ENODEV;
> +		goto out;
> +	}
> +
>  	/* LED Setting Rule :
>  	 * AABB:CCDD
>  	 * AA : MFA0(LED0)

[Severity: Medium]
Should sr_tx_fixup() fix the modulo divisor instead of working around it?

In drivers/net/usb/asix_common.c, which sr9800.c is based on,
asix_tx_fixup() computes ((skb->len + 4) & (dev->maxpacket - 1)) to detect
framed transfers that are exact multiples of dev->maxpacket.  In
sr_tx_fixup(), the bitwise AND was written as modulo % while keeping
(dev->maxpacket - 1).

Because sr9800 sets FLAG_MULTI_PACKET without FLAG_SEND_ZLP,
usbnet_start_xmit() relies on sr_tx_fixup() to pad exact multiples of
dev->maxpacket.  Dividing by (dev->maxpacket - 1) checks multiples of 511
or 63 instead of 512 or 64, failing to pad framed 64-byte or 512-byte
transfers on real hardware while spuriously padding multiples of 511 or 63.

Changing sr_tx_fixup() to use ((skb->len + 4) % dev->maxpacket) fixes both
the framing bug and the divide-by-zero without needing the sr9800_bind()
check, since usbnet_probe() already rejects dev->maxpacket =3D=3D 0 with
-ENODEV before register_netdev().

With the sr9800_bind() check in place, the new maxpacket <=3D 1 guard in
sr_tx_fixup() is unreachable dead code on the transmit hot path, and
returning NULL with FLAG_MULTI_PACKET set skips tx_dropped accounting in
usbnet_start_xmit().

The commit message also inaccurately claims that sr9800 requires
maxpacket >=3D 2 because of the (dev->maxpacket - 1) divisor.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212140547.1554=
861-1-pointerliu@126.com?part=3D1
