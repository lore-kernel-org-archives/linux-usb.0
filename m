Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710454;
	b=VuN9zBTiSeHD8DBgGUrUMGAAbMKPxvSI09qxDi2FyiLV0ImYTXNdRw9h+rdTl9EiehFO
	 DOv7NM9e4t4xluoPbRRJPAtQftQuPYT4ABzD+MbA7qfXdT0U1fTnJLmkrMSxbmgmQlr/o
	 VZ/ZTrq1lvWyr8WG3X5v9keO1mDCgWUPyA5VEcUWkFqjQdBmx8hFWb2HTfGRrHWikLQsh
	 HJDrL5bd5TikEbUSzIRQ3jm+xL+Vww7n2bSyJQ/LhmW6NhxWaIJUGX8KxxoaAAI2a4yyK
	 nFOfeiynYWxJcRCsZTT6aOsNZPSjeCNcrA+/0DUWFc5HLMd+Q71+fgT3M4PBkNvkz4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710454;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UmBmsyhXhpQnpaQfW+hJ6gAaX9I73JNPCzw/SQnMVBo=;
	b=BTFfDgwdPzrtuaZMpwPEK954V5s+kUQ/q78dupnTT51yLUKDTPrqiQGglhg9X2dsyAE1
	 7aMw+Cj8kBuwqbxgMW+6tp9g7MTORhsfId9CCM9EWj+olgfKOtISSlR/2bXUvjNDKQv15
	 wzYqOQV8jsrfORKUzfIUpA7Xd9bNhiB4nwReQUpag7YeGlUF0DKz9qlL3IiDpqqqFO3vl
	 JoS9g7PaI+lTmUxaxUTvjiOKzVNX9SldNaVYyK+3msgd+9DmxXwexL14VX4y9trK7Jrmi
	 3eqL7R5fFXhfEZCOY9Bg83sPZG7+O2kz47xTvdyfv9jUtq5/ZN+PrAjYYe8KPf4/1bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Gz/j11sX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55C9F606A31F;
	Thu, 31 Dec 2026 09:47:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gz/j11sX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 725EA1F000DB;
	Thu, 31 Dec 2026 09:47:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798710453;
	bh=UmBmsyhXhpQnpaQfW+hJ6gAaX9I73JNPCzw/SQnMVBo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Gz/j11sXuMYWmuzrdOj84Nv8yGVNjJnqUYVsMOKWRimSculDCCRKThMJyZHFuOUi+
	 lMudiJ1m6RNDkvmSa+VX4sCZf8VnUm5x20PAcfbhf4BwsvN2Ucl2uIegrurp+kCea1
	 6RBhXA2W0xHvnF/lCLczMRlnMMzVW+iyWxAT/1ZutSOlplbG6XvRCXh/3CnjC8g79b
	 q6VSwBxvHXjK6FAlzNvMccoZNBM652S9bypPdN0fFEIrfD8paeTb+pFWlVW6RDBk2k
	 CCs4EUuEz+/9GDjS3r2PUyW+OImzHqZ3MjBu9VE0CBwO8IwROernWrsLpr367Ya5eu
	 OLxREnFrDm24w==
Message-ID: <sashiko-outbox-293805@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 07/13] phy: qualcomm: qcom-uniphy-pcie-usb3-28lp:
 Assert reset on clock enable failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "George Moussalem" <george.moussalem@outlook.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261231-ipq5018-usb3-v5-7-487dc1ef1241@outlook.com>
References: <20261231-ipq5018-usb3-v5-0-487dc1ef1241@outlook.com>
 <20261231-ipq5018-usb3-v5-7-487dc1ef1241@outlook.com>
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
Date: Thu, 31 Dec 2026 09:47:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] phy: qualcomm: missing Fixes trailer for commit 74badb8b0b14
--

commit 2219d66ea3059675c98273a54fe617576166596c
Author: George Moussalem <george.moussalem@outlook.com>

> phy: qualcomm: qcom-uniphy-pcie-usb3-28lp: Assert reset on clock enable f=
ailure
>
> When the PHY fails the enable clocks, it leaves the PHY out of reset.
> Fix this by asserting the reset before returning the error.
>
> Tested-by: Stanislaw Pal <kuncy7@gmail.com>
> Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.co=
m>
> Signed-off-by: George Moussalem <george.moussalem@outlook.com>

[Severity: Low]
This fixes an error-path bug in qcom_uniphy_pcie_power_on() that has been
present since the driver was introduced.  Should this include:

  Fixes: 74badb8b0b14 ("phy: qcom: Introduce PCIe UNIPHY 28LP driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-ipq5018-us=
b3-v5-0-487dc1ef1241@outlook.com?part=3D7
