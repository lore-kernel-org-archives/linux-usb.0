Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353037;
	b=tjalVah1m7ZhfkOv0IeRYAXLJwtiFMqzlNjWkT2rD5FymkeBY8WDv1Dkkczm9yAQkx2X
	 MIJt63g5GkzcLzptNcJPD/8S8ainVfWunY3jrfN05wi/YL2mg5waFifXRgpeiTndUQtQB
	 z21zKQ/LEZalEa0rAeeWwMBXi9kc1hrR6XMFKtSTOFTAua6qL8JOMvcgv4d7MpFxqpHVF
	 JkfzuYALhbjE+pNNSK+rKZEF5Fetv4b/KX7LiT7W3zKn/+NBJF/We9gs1ejfh0UK+4wtG
	 0hccfEXtMPA54rJuSPMWW5WVyzU8iSIUbFxni1rECcA3Oc5rUrwI6Hra49WcYQ846IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353037;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XIsCOvmVQSrywBO78sCmkWCloNw4vCjFHH65+Ijrmig=;
	b=hcQfGFqv4Ywq2pUl8uwM9mUuRQgWFyLoUQu5iE56DsMk7KumyWZ2y+RZFggma92MTTol
	 GcyQihcnaZYK+uM4cjGlpsfgv8+ZHeFKQLEUSKz3rkdYH/ZUenDtmsWFThtMwwfUHSl6t
	 CZ+Z7Nft6NR7lyLml6+FUKgdBlnVbnqvhY0VqJ9ULpOUPJi8glakJ41KtCcDvDo/e5+Ju
	 UelMlmyi5AsDul+V0UVS6CYQ7J7p+A7VmtuC8bd/8kAwgF9MFri3Xn+98Numj6UEkYIXz
	 E/w+iCK1LHtID+fq37p+OA1rvXSOApGO8fv8HebRB/+SSRPi2rHHYTFSm/DziF5GZGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aK9QDssu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0FB7606A31F
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 16:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aK9QDssu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B103F1F01564;
	Tue, 15 Dec 2026 16:43:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797353036;
	bh=XIsCOvmVQSrywBO78sCmkWCloNw4vCjFHH65+Ijrmig=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aK9QDssuu2I73IBU9vXg+gqxHF0VnXl6y3In7MsInLCg8cLxU8ahm2UwuOREqjgy0
	 ZfZoTeWv/M76/hw4MnAFBwDdi7JU8mLMruX0EiTsZ6iXZynYD6qas5F/YGTw3QvRwZ
	 LxLQ0kstUMemPQZQ9grSVlxQVt5RRC+pHp1NI+P0K+1W/7knZPH5SKhjvG0RUpXmeJ
	 1xR7hK7RclsjVzpHLsCS2slGToAxPGKCrt8nGmDrgy4fxjXYJ9NkZcpBK0VqQ+ixvQ
	 WlWRnDD+jtx+4idam/DUWOPy4jP+mOjUTvdy2JGeT2+Pww0TGzDdfk86rMCfbse8BT
	 59YUdei9k0fjQ==
Message-ID: <sashiko-outbox-271107@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: dwc3: Move USB2 speed lookup to host layer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mahendra Reddy Cheemalamarri" <mahendrareddy0435@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261215163011.271141-1-mahendrareddy0435@gmail.com>
References: <20261215163011.271141-1-mahendrareddy0435@gmail.com>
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
Date: Tue, 15 Dec 2026 16:43:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: dwc3: dwc3_host_get_usb2_speed() keeps HCD hack and
  lacks locking docs
--

commit 40b9c1022874a6f2df4dd716147f05ba0cc4ddb0
Author: Mahendra Reddy Cheemalamarri <mahendrareddy0435@gmail.com>

usb: dwc3: Move USB2 speed lookup to host layer

This commit introduces dwc3_host_get_usb2_speed() in the DWC3 host layer
and updates dwc3-qcom and dwc3-qcom-legacy to call it instead of looking
up the root hub child directly.

> diff --git a/drivers/usb/dwc3/host.c b/drivers/usb/dwc3/host.c
> index cd1e5204ac3a9..dcf326b1125a4 100644
> --- a/drivers/usb/dwc3/host.c
> +++ b/drivers/usb/dwc3/host.c
> @@ -82,6 +82,28 @@ static const struct xhci_plat_priv dwc3_xhci_plat_quir=
k =3D {
>  	.plat_start =3D dwc3_xhci_plat_start,
>  };
> =20
> +enum usb_device_speed dwc3_host_get_usb2_speed(struct dwc3 *dwc,
> +					       unsigned int port_index)
> +{
> +#ifdef CONFIG_USB
> +	struct usb_device *udev;
> +	struct usb_hcd *hcd;
> +
> +	if (!dwc->xhci)
> +		return USB_SPEED_UNKNOWN;
> +
> +	hcd =3D platform_get_drvdata(dwc->xhci);
> +	if (!hcd || !hcd->self.root_hub)
> +		return USB_SPEED_UNKNOWN;
> +
> +	udev =3D usb_hub_find_child(hcd->self.root_hub, port_index + 1);
> +	return udev ? udev->speed : USB_SPEED_UNKNOWN;
> +#else
> +	return USB_SPEED_UNKNOWN;
> +#endif
> +}
> +EXPORT_SYMBOL_GPL(dwc3_host_get_usb2_speed);

[Severity: Medium]
Does dwc3_host_get_usb2_speed() actually avoid direct access to xHCI HCD
internals?

The commit message says this avoids accessing xHCI HCD internals and drops
the layering-violation comments from dwc3-qcom and dwc3-qcom-legacy.
Relocating the lookup to host.c still reaches into the child xhci-plat
device's private drvdata via platform_get_drvdata(dwc->xhci).

It also dereferences hcd->self.root_hub and calls usb_hub_find_child()
without holding device_lock(&dwc->xhci->dev) or
usb_lock_device(hcd->self.root_hub), which usb_hub_to_struct_hub()
requires.

Exporting this helper via EXPORT_SYMBOL_GPL() without kernel-doc turns
that workaround into an undocumented cross-module API without stating its
locking, role-stability, PM/unbind serialization, or 0-based port_index
preconditions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215163011.2711=
41-1-mahendrareddy0435@gmail.com?part=3D1
