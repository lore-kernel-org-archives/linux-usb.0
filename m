Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802206;
	b=1GKAV1g2UF5O+Zp8Xi4NnIwNC32/CVnj1OM3W8kOu/BSpwDbaf1BoTLeJrn2QGTpUgef
	 AsU8CGagB331/hc8yXpOkCov1VGsEZtKrTktodnfZMRaE3g7lkExmpQPtwLbAhwVV6OhU
	 QAOHjXdWeXjZdchV0L5/wNEXhePTxrHZZU6aT8GdExxKUqUZEnCAYJ35LZD7vZvd64qft
	 I+yphPdgQPXT/Tn+uG1x+PL25o4a5sd9zI+Z+9yLSRLu4B0YwGfGx3XY9pLSTvXBqP5l4
	 H7yejfdWaBP8MpTuc8sy5sBIR99Y4BdXLhjpt7aZyOcNoD9EjUTBz+O+2QeBnioMLwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802206;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WFK4YMEYkJ5rZU+8rZCaRGmCTQlludOtQInNAP8lq8k=;
	b=1VtmEKK9EgZbRr4fgW7+T2AecIj512xs/6HKDyJarM46fxC6LfjDP/ipU15IRF7ZFEHE
	 sBBprYPBqBrb+UBwGQWX/q7eT7V6CsCQeHB1ao11n3VFeNiWKl1218nwtmFz4qGMRPFU8
	 USBcxQVVD2yT/Z8ScYSVwl0A9DVcG0f7kB3DDxMK7KfaPpMmHlkHfDxchzxsYZs1z1WeG
	 FMQvqkIclmnz3Xzro++s6Owm+DcBr5uc5PbXCaEoI3Aj0xRgRqt0mPq1zm0Awva5druvc
	 3If3EgkZzGwNvKu2LSXqjqnotZel/vWqyuNBlhcxtMO8xe3vuX1iCLbtuEopPl1SWGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lBn1MbIA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13F11606A334
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 07:43:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lBn1MbIA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 976C81F0092B;
	Wed,  9 Dec 2026 07:43:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796802205;
	bh=WFK4YMEYkJ5rZU+8rZCaRGmCTQlludOtQInNAP8lq8k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lBn1MbIA1PkrmwwbClUnQV0x3JG1ND8pWZ6W7Z3Y6Ev46nJfLHITmk6mRqymUpKOL
	 yJy4mIgTQXnKybblKrM7C5TEvyeyXpjpPoWQCQmEbMdJ2EUar2/HeIOWunixE5Esc8
	 tkxIVM3tfQiKQXozdw69fcHY2cytz1lzln1upxOdCA6FvK6uLOU/OZX9Hgrb65rWvy
	 1imHxfy1nAxbV3+uDZqJgLGwCmDzDo1qZ/j2aSakOhaHJnFgD61jr3FAq6JXikKr3C
	 h5QZpN9fSO3EhVpxXKw4e/KlIp+NIW4agCpotc1YF4ZX7f08m+JJPvVHcHrcqwFLni
	 WOEnMH3toknMg==
Message-ID: <sashiko-outbox-258285@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: dwc3: gadget: Propagate start errors in soft
 connect
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stephen Eta Zhou" <stephen.eta.zhou@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261209-codex-dwc3-soft-connect-v1-1-c939058c4294@gmail.com>
References: <20261209-codex-dwc3-soft-connect-v1-1-c939058c4294@gmail.com>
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
Date: Wed, 09 Dec 2026 07:43:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: dwc3: missing Fixes trailer for unchecked
  __dwc3_gadget_start()
--

commit 2d26538d8ff5260e9e6dfe50e049e37c550cb0ff
Author: Stephen Eta Zhou <stephen.eta.zhou@gmail.com>

> usb: dwc3: gadget: Propagate start errors in soft connect
>
> Occasionally, EP0 initialization may fail, but the subsequent process does
> not check whether the EP0 OUT and EP0 IN endpoints are actually enabled in
> the DALEPENA register.  As a result, the DWC3 controller may still enter
> the running state even though EP0 is not properly enabled, preventing the
> host from completing USB enumeration.  In some cases, retrying the soft
> connect can successfully initialize the endpoints.
>
> This change adds an error check to abort the process and return the error
> to the upper layer if EP0 initialization fails, allowing the upper layer
> to take further recovery measures.
>
> Signed-off-by: Stephen Eta Zhou <stephen.eta.zhou@gmail.com>

[Severity: Low]
This fixes the unchecked __dwc3_gadget_start() call introduced in the pullup
path and later moved into dwc3_gadget_soft_connect().  Should this include:

  Fixes: a1383b3537a7 ("usb: dwc3: gadget: Restart DWC3 gadget when enablin=
g pullup")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-codex-dwc3=
-soft-connect-v1-1-c939058c4294@gmail.com?part=3D1
