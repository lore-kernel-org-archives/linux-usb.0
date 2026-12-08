Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740542;
	b=zcPtJd+F7p94wbBruNMLiPWSr2FB4XOrzviQMXKDatvIm/9G4JtockECnNhpX/zFsRSy
	 DQQBhwaWeHaGId/zeG/n1lv6U4wQ6xT5C0uV7A2sYdu1kNb9GT9BshVfmK01uAmACFLFV
	 1V7H5jQ5kq44+ei4jBq8uKCDNM1UV/bPA1PhKwWL1bJD7s8WVou9OSHzDJ+l/9gz3Js50
	 r11BApE5CwIAWokpHJYTrtX1kjNnpeyn7za3r//ZDLeAGKua0zqzNnrHNmfhSLUFGBi0O
	 XQbra4ei5BdLXCkYQpVyOtgx+zoDcy0F6+VNIL7Kx042UpFzTmon3sv+qHDc9BrPWUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740542;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JxqohWAZVq5j+w22pe3EhNAfz6nBMWyveqII9AOMHS0=;
	b=oHpTrY+bQ/J+CmO7ZFY3SXJxEmq15QFjbEjLyNlmoO2+WjXk2e8kJRGgrNtuD+K4yn9c
	 Z5psJrI1iSJD9rVfjzWnYs3NkTHbYi5AvPKImPA2EH3Q0UK57dOamTAJxW44nTsCyOqOi
	 121IePQ2x3h3NGj2L1sz16nvO1ogHyVgCAQ6GEYHSWJZ6SrI24TljTlqWhcWawidY66tZ
	 oz5gDHwb/W3QvIWJ+dpXlc8Huc/Bqi0wR56PUSF8djC1EVJ3NQbgvH4qEDlcSf2T0qbFx
	 sqW6mu5W4vkh3pqYTqBxCpJ1Xj4dPwVRvZaF32KxCw5hosn0WZgjmbhEue7L8Q/+aCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PehNOF8A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9F92606A31D;
	Tue,  8 Dec 2026 14:35:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PehNOF8A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AE3C1F0092B;
	Tue,  8 Dec 2026 14:35:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796740542;
	bh=JxqohWAZVq5j+w22pe3EhNAfz6nBMWyveqII9AOMHS0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PehNOF8ANZybQlg46PB4gjg6XgjeT5Yyn15qTEFL7KWk+5qFl/WFrnJAECu9AMDUL
	 MRUbcCHSW2pbyiEwuvOFo1BpNQhHDj2/gH8qenIBDsBhEfvuaqB9YMBHP7jvj7SMkl
	 DrvDpTG6jFqpUq133miTm/4tFZKr+DSUr8tIV2pjcueeyOLraFSLoPqSQiUa7uvCHo
	 oofV/qDLSUWoXlvpyF7Gl4MXZbEwe1sNkcguiALzzhZA0n3iW/HJsiwGVJ2Y1T9m86
	 KYCLAnpS3yWeqbyWAYjEgWkhX6kihu4r2esdPE6uslYf/hez5G2lStj66F3hJ/qR17
	 E6b+DxqeRETMA==
Message-ID: <sashiko-outbox-256759@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 05/11] usb: xhci: tegra: Add support for Tegra238
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jon Hunter" <jonathanh@nvidia.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208-tegra-usb-v3-5-64bea49895d1@nvidia.com>
References: <20261208-tegra-usb-v3-0-64bea49895d1@nvidia.com>
 <20261208-tegra-usb-v3-5-64bea49895d1@nvidia.com>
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
Date: Tue, 08 Dec 2026 14:35:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] usb: xhci: tegra: unserialized shared BPMP SS reset without
  can_sleep
--

commit 8fea8b56fc0dfdf90408565a60d2a83da18ce214
Author: Jon Hunter <jonathanh@nvidia.com>

usb: xhci: tegra: Add support for Tegra238

This commit adds Tegra238 XHCI support, managing the host and shared
SuperSpeed resets directly on SoCs without powergates.

> diff --git a/drivers/usb/host/xhci-tegra.c b/drivers/usb/host/xhci-tegra.c
> index aec928550750f..78410d15310d3 100644
> --- a/drivers/usb/host/xhci-tegra.c
> +++ b/drivers/usb/host/xhci-tegra.c

[ ... ]

> @@ -1744,28 +1788,39 @@ static int tegra_xusb_probe(struct platform_devic=
e *pdev)

[ ... ]

> -		tegra->ss_rst =3D devm_reset_control_get(&pdev->dev, "xusb_ss");
> +		if (tegra->soc->has_powergates)
> +			tegra->ss_rst =3D devm_reset_control_get(&pdev->dev, ss_name);
> +		else
> +			tegra->ss_rst =3D devm_reset_control_get_shared(&pdev->dev, ss_name);

[Severity: High]
Can concurrent calls to reset_control_deassert() and reset_control_assert()
on tegra->ss_rst race with tegra-xudc because the BPMP reset controller does
not set can_sleep?

On Tegra238, resets are backed by tegra-bpmp, whose assert and deassert ops
sleep in tegra_bpmp_transfer() waiting for IPC completion.  Because
tegra_bpmp_init_resets() does not set bpmp->rstc.can_sleep =3D true,
reset_control_deassert() and reset_control_assert() skip rstc->shared_lock.

CPU0 (xhci-tegra)                     CPU1 (tegra-xudc)
tegra_xusb_activate()
  reset_control_deassert(ss_rst)
    deassert_count: 0 -> 1
    tegra_bpmp_transfer()
      [sleeps waiting on BPMP]
                                      reset_control_deassert(ss_rst)
                                        deassert_count: 1 -> 2
                                        returns 0
                                      accesses SS regs  <-- still in reset

Accessing SuperSpeed registers while the block is still in reset can trigger
bus errors or controller initialization failures during boot or resume.
Similarly, a concurrent assert and deassert over separate BPMP channels can
complete out of order, leaving the block asserted while deassert_count is 1.

Setting bpmp->rstc.can_sleep =3D true in tegra_bpmp_init_resets() would make
the reset core serialize shared BPMP reset transitions under
rstc->shared_lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-tegra-usb-=
v3-0-64bea49895d1@nvidia.com?part=3D5
