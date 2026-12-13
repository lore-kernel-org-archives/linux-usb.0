Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171789;
	b=CT54eBQ75NdiITCUEGZaiYgX91nmyjDsuCfxOrwgh0BXVH3F+2qdQ4SlSrzUrblPtKsl
	 0N4gAUX3zudh/kdSSsscTsm9m1uhCLXpyewqJscNatpvV1+43Llqjd4ZuMXg0MYKmaSnT
	 2Wfvq6liiR9FFrsesITLz1bxLKo8+LNGpMpYdsxZ8YSAtIwbtH88OgDWShaWQg3M/3/lZ
	 2T6xaY9nh3jeyzvCqQY9mn/OrdMH3WO1txQoNMmdGb5fbSf6rJg8VvIe+RnUUlpbqFeuO
	 jwfmrFPpzStBNmpHLqx/TGCu1d+fXgXL+F2s8Vrx2KUbiEEczKTg5UoZH8u0tKso4Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171789;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=FaxyEKOYVaJv+GnlljXv1lcBPfUD3rO5pPBrePuShWw=;
	b=GufAqcQVZ2SLVEKlmttZhqapBo0IxWU7wDZeIKmt3QBA2R97AgEUT4TTrHKVjKHpujcg
	 gMXtQiJQibXvc0yrDMZMO8IeolDoMQq/947osFqc8G11vLPNk8BxKHYT43OfvrUPhPDwG
	 no5RaweN+TKtITH5AdWdir01JCzxxrWH6vLmMDc3f8MfdGH3inxt1/Lk6ft2fRcH5T4H/
	 KHrBjvUpuWLUSp6/j/3rL/hiHO93mlTGSP2oYU1iZs9d7FKFsXj1px2SNp3/xegzYmeE4
	 zEzIRAhzY501wIwCx+FKBNGmNps6Lx049rBoMQJZ2lx6I1I1wqfvw5oeiG0X7aWCM2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dhDS/FiR";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21A13606A336;
	Sun, 13 Dec 2026 14:23:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dhDS/FiR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B8D21F00936;
	Sun, 13 Dec 2026 14:23:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797171788;
	bh=FaxyEKOYVaJv+GnlljXv1lcBPfUD3rO5pPBrePuShWw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dhDS/FiR4KPYjWKTzu8gabpljA5IwZv1D8cU6z4scN4468x/nHoiMJzbWR3iAFD3Q
	 LjLmSSN5cfzipI+gtHIUKlGENdPz0UdMu6A7HEqk2d25TXaLiZHYbg0S715ilLnZc2
	 Xeqh2zXCBsjxyzmewNt/LJgs7cDl5mmPpE02y56AmQtW4Kk9ebfSkldQ/0wJekbIKw
	 pEmTj7XsW+DWFOZw95HumjQKwpvktGpf0SPwQW8vSFBYiB2jVP6h1TbSkGB39+BBTi
	 pdgKxYZxny9nCu/i6+X1on2vfJjsUEPmXJZLbl4JlZ7vHH6dwBX1pDhGDWbTxbes/f
	 kq9yJblTGqTXA==
Subject: Re: [PATCH net] net: usb: sr9800: reject endpoints with maxpacket <=
 1 to avoid divide-by-zero
From: netdev-bot+sashiko@kernel.org
To: pointerliu@126.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, linux-usb@vger.kernel.org,
 netdev@vger.kernel.org
Date: Sun, 13 Dec 2026 14:23:07 +0000
Message-ID: <179717178789.3136.4518880898666765414@kernel.org>
In-Reply-To: <20261212140547.1554861-1-pointerliu@126.com>
References: <20261212140547.1554861-1-pointerliu@126.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch treats a typo as a hardware rule.
- [Low] The commit has no Signed-off-by: tag.
- [Low] The `if (unlikely(dev->maxpacket <= 1))` guard added to
  sr_tx_fixup() (drivers/net/usb/sr9800.c:120-123) can never be true.

--

net: usb: sr9800: reject endpoints with maxpacket <= 1 to avoid divide-by-zero

This patch makes sr9800_bind() reject devices whose bulk OUT endpoint
reports a wMaxPacketSize of 1 or less. It also adds a guard to
sr_tx_fixup() that drops the skb when dev->maxpacket <= 1. The aim is to
avoid a divide-by-zero in the padding calculation in sr_tx_fixup().

> Fixes: 19a38d8e0aa3 ("USB2NET : SR9800 : One chip USB2.0 USB2NET SR9800 Device Driver Support")
> Cc: stable@vger.kernel.org
> Zizhen Liu <pointerliu@126.com>

[Severity: Low]
The trailer block has no Signed-off-by: tag. The last line has the
author's name and email but is missing the "Signed-off-by:" prefix. Could
the patch be resent with a proper sign-off?

> diff --git a/drivers/net/usb/sr9800.c b/drivers/net/usb/sr9800.c
> index 6fd33a5b2279c..86ae38adc0ead 100644
> --- a/drivers/net/usb/sr9800.c
> +++ b/drivers/net/usb/sr9800.c
> @@ -117,6 +117,11 @@ static struct sk_buff *sr_tx_fixup(struct usbnet *dev, struct sk_buff *skb,
>  	int padlen;
>  	void *ptr;
>  
> +	if (unlikely(dev->maxpacket <= 1)) {
> +		dev_kfree_skb_any(skb);
> +		return NULL;
> +	}

[Severity: Low]
Can this check ever be true?

For sr9800, dev->maxpacket is set in only one place: usbnet_probe(), after
info->bind() has returned successfully. It is read from the same dev->out
pipe that sr9800_bind() now checks:

drivers/net/usb/usbnet.c:usbnet_probe() {
    ...
	dev->maxpacket = usb_maxpacket(dev->udev, dev->out);
	if (dev->maxpacket == 0) {
    ...
}

The bind-time check already rules out maxpacket <= 1. This guard adds a
branch to every transmitted frame and has no effect. If it ever did fire,
the skb would be dropped silently, with no tx_dropped or tx_errors
accounting and no log message.

If the padding expression below is changed to use & (see the next
comment), this guard is not needed.

> +
>  	padlen = ((skb->len + 4) % (dev->maxpacket - 1)) ? 0 : 4;

[Severity: High]
The commit message says:

  sr9800 requires the bulk OUT endpoint maximum packet size to be at least
  2 bytes because sr_tx_fixup() computes padding modulo (dev->maxpacket - 1).

Is the % here a copying error rather than a hardware requirement?

sr_tx_fixup() looks like it was cloned from asix_tx_fixup(). Both use the
same FLAG_FRAMING_AX framing and the same 0xffff0000 pad word. The asix
version uses a bitwise AND:

drivers/net/usb/asix_common.c:asix_tx_fixup() {
    ...
	padlen = ((skb->len + 4) & (dev->maxpacket - 1)) ? 0 : 4;
    ...
}

That version adds the 4-byte pad only when the bulk OUT transfer would be
an exact multiple of wMaxPacketSize.

sr9800 sets FLAG_MULTI_PACKET without FLAG_SEND_ZLP:

drivers/net/usb/sr9800.h:
#define	DRIVER_FLAG		\
	(FLAG_ETHER | FLAG_FRAMING_AX | FLAG_LINK_INTR |  FLAG_MULTI_PACKET)

With those flags, usbnet_start_xmit() neither appends a pad byte nor sets
URB_ZERO_PACKET when the length is a multiple of maxpacket:

drivers/net/usb/usbnet.c:usbnet_start_xmit() {
    ...
	if (length % dev->maxpacket == 0) {
		if (!(info->flags & FLAG_SEND_ZLP)) {
			if (!(info->flags & FLAG_MULTI_PACKET)) {
				length++;
    ...
}

That leaves the driver's pad as the only thing that ends such a transfer.

Take a high-speed link with maxpacket 512 and a frame where
skb->len + 4 == 512. Then 512 % 511 == 1, so padlen is 0. The URB goes out
as full 512-byte packets with no short packet or ZLP to end it.

At full speed (maxpacket 64), the same happens for every multiple of 64.
Going the other way, frames with skb->len + 4 == 511 or 1022 get a pad
they don't need.

How SR9800 hardware handles an unterminated transfer hasn't been
confirmed. The difference from asix_tx_fixup() and the missing terminator
can both be seen in the code, though.

The bind-time check does stop the divide-by-zero. With & instead of %,
though, a maxpacket of 1 becomes & 0, which always pads and cannot fault.
Neither the check in sr9800_bind() nor the per-packet guard would then be
needed.

Would changing % to & be the better fix here, with the commit message
updated to match?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212140547.1554861-1-pointerliu%40126.com
