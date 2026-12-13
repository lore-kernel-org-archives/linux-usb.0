Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797153473;
	b=onTdR3jWP5PeAPbGxsSbCBGIFb40wFNbu4m6kR8TZ6EGZhA9Yz88wv/NHKvXepAImnxQ
	 tX/141iM4VuXYwR+AAZJZvIUhbHJgz2C/E6AVJ5sC+Xvfi28aHy8Wo/eKph4EEaYPIxYo
	 AvAcK6l4uigehEWOL4N77xSpvqXuB26ya/Yr42PSnptt8fYe4bEZdUOBB7LB73DOQSbLa
	 DCm0c3zDb2/jAJRr1P4mGjN5PseXt2xDDGDuGxbdBAA0qCtz2bpXbFdHgPw2t0Rf3wlmW
	 BCpx1/E3i1nGv9YVab4kvHfWm3laHJq35V5Q59KejyMRA48yFbgk9RN6KJb4LNnYEpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153473;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=tCHRVmQOAJaXVP3PFbGNNIIuOTrmnnSYykHU9h12tj8=;
	b=TZEvsRCoHORXZzBm8Sg022MK32vPCRg9ENV4ZeV6hrfWTko/c5iXKgSaCLf/XJweNN/i
	 xh8mexJTzlr9zJeUO7QPjZOUjaiM9upUSL3ROCBQG5rvVUlY2PJElmlj6VUfbXULfy7KC
	 mIaOKw9/QQzA0eX7q9+96kMKTtCo5mw9LNFPS1Hjyy2hi5g/2faVosTdfF/WMgXeMLcko
	 WfNUDzKMMPZEA50Gzcl/ZowriT2YDOAffXBVCI5z6EaLkXyAnqUs5HFzp43FF+7HByc5s
	 tE3c4jwLz2hI68x16LOe4Z8NkM7VIHBCZXlFa1TEf3Z7mbwm9qbG683Go5fU7Gej38g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=Z4SQkl0e;
	arc=none smtp.remote-ip=109.224.244.18
Received: from mail-24418.protonmail.ch (mail-24418.protonmail.ch [109.224.244.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E486A606A31D
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 09:17:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E486A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=Z4SQkl0e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797153467; x=1797412667;
	bh=tCHRVmQOAJaXVP3PFbGNNIIuOTrmnnSYykHU9h12tj8=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Z4SQkl0eFUJZN9o4i1s8rnsqUewrFXuDlGO0ANeE/KOa5L6Q6KnZ/Xwwset7FBiy2
	 v142q8rIA+9YDFcJ0QVeJS0uEOmqtIpFCUh7+gnHK3bKySNv9Ca44O/hgGzJC2C3MG
	 q+10vdMecQmgNKSneBRh1zwnFjSKLKPqp8xuCwpRQRTyrT0RtNbiLicJcne9uOvJoQ
	 LOthUuf5KZQ2PLJxYD0PZpUQj1UTvpYq/AuJcYeR7sVs1h4ts8MaNOIL8MC2/fIFDf
	 8A2oa3xVOvzN9QsgmdmUxjjK5KKa7NilhKHmJwBKkDwY2Mwrk+XJ9DtExvxvGkKpC/
	 tMxs+xk1oqkFg==
Date: Sun, 13 Dec 2026 09:17:45 +0000
To: venkat.yadlapati@yahoo.com
From: Roman Vivchar <rva333@protonmail.com>
Cc: Chunfeng Yun <chunfeng.yun@mediatek.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, Neill Kapron <nkapron@google.com>, linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH 6/7] usb: mtu3: Support VBUS sensed outside the controller
Message-ID: <8ijoRCya5a6Ui6CO0cAqEi1rmh8EvrWV1gMYvhs0EnL1Um84ZcnJiI7j7J5h3IXQSvpiXqemjk93VbIDVGP6TeMqtuUlSwuFICyjjJK57cg=@protonmail.com>
In-Reply-To: <20261213-aries-usb-v1-6-6760cea7bdb0@yahoo.com>
References: <20261213-aries-usb-v1-0-6760cea7bdb0@yahoo.com> <20261213-aries-usb-v1-6-6760cea7bdb0@yahoo.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 99639dd7a0d1507a5d893ab4262774c1bc37a41a
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Sunday, December 13th, 2026 at 10:36 AM, Venkat Yadlapati via B4 Relay <=
devnull+venkat.yadlapati.yahoo.com@kernel.org> wrote:

> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
>=20
> On the OnePlus Pad (MT6983), VBUS isn't wired to the controller: the
> MT6375 PMIC senses it, and its Type-C port controller reports the
> attachment through the USB role switch. Without VBUS, the device MAC
> never sees a session, and leaving it in device mode while nothing is
> attached keeps the controller and its PHY powered.
>=20
> With mediatek,force-vbus, force VBUS valid in the device MAC while it
> works as a device, and start or stop the gadget session on the role
> switch requests instead: USB_ROLE_NONE now really stops the device
> controller, after the gadget driver has finished its disconnect, which
> it may need the controller for. The role switch callback does this
> synchronously, so TCPM can't use the connector again before the gadget
> is detached, and the role starts as NONE until TCPM reports an
> attachment.

This is the wrong layer to handle this. Nearly every mediatek mobile SoC
since early mt67xx (and even some mt65xx!) has this exact issue, including
many MUSB-based SoCs. Adding workaround in MTU3 doesn't fix the problem
properly.

This should be handled at the PHY level instead. Take a look at the T-PHY
draft [1] and check if XSPHY has similar way to force role.

[1] https://github.com/mt6768-mainline/linux/commit/3ebfa3c6feb97a45716a095=
a80b69191f8c9f55c

Best regards,
Roman
