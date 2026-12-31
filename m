Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710786;
	b=Fpofz1hddigvdFOUBdz5mUzrKRgVrlL8mI1zdzvhPtJOklQE6E6Kowi3+sgF0Ihf0YWP
	 z2lwy/A7zD45Gi83lQmTVuIhJkCK7CrW6BMwFcgVSvIV5cxxkd2RaEs/CvzrsmEyzk1fs
	 4vVbju75AaEBcq8aTWld3fbNjLSDq3pHNspImpP+xr72wPnA1AJrxPRkPRzV+dNEMeqWI
	 bqnq0Svft8wLKp6/sukR6CIFJh9V3xhiNWRXZEZnI8YA/3XpxxQIZ4P9gtF4WHGJ9IIFU
	 jGm3bVDQGF2cg3Jm2+YrLSquscahN+kqyk7zAbPZjlvUUD8TiiKtW6IIHm85LPlH+OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710786;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iB4adK+8oNHpalb6PI/aiW41eVDXkXuxlZoRhkmAstA=;
	b=iipdIplo6HF+nuU0v++MSt+9lJybJNRppQT3VVIHZrPKfxm1oBpK3cX/ncZq+zNi5p8R
	 xeM+c9/lgK0vavBKKF/WRv2gjqS287lxBdZURMWAtXnzJM/Mm2/n6Ca9eaeOjdPzkmGcy
	 a8s+pTcBQX3F3eisLfLqzHI9TGnJw2n9PqPmGqlhcXo7fwejHC12ohs/VwFJzS9GrBIV9
	 LMNo1Kv4Bgso089a6IzmlsF90lKR3vxPiiOp6vR+WwMR/aPfuMle4VahWuw1B0AzWLjEX
	 V4E5utSWZ9oP5D7Jjyh1atIO3oah0YBhfRz14PLAoM5rRPt55Tq3abZeQOeM8ZPDtDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cxvc0GiH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0798C606A31F;
	Thu, 31 Dec 2026 09:53:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cxvc0GiH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 759E11F000DB;
	Thu, 31 Dec 2026 09:53:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798710785;
	bh=iB4adK+8oNHpalb6PI/aiW41eVDXkXuxlZoRhkmAstA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cxvc0GiHuRPqvOd1LS5qjiEC4dLLxVadlG2cxBlhMFrXHLodjh/RZRMkvL+/M+jHv
	 6G7cM6HuBikJjAGSxXEi4alZ3oLJOfkywQraqiqCIIC7KSLewvmEQxQUBvAa2uSQ5A
	 cbj2WFjeWXFNOlpgAlHeXQK+uScwQlGbUG3vvu6x7caCHtycSNdjLRYBEsFP/8ljG/
	 wMGZ91JwZKBl/D9eYZ6wH/myqb3TNbyMKHopvzn4Q2/vos+k9tICTNLQDPAZ0BwZDb
	 y7Y561qT80tzGERPmT5dq8VM1jmkwgU0YZMvNKkQgmR7NwD27CJ++uz+Vd/STRrZGT
	 7GAqnC4XJ9ugw==
Message-ID: <sashiko-outbox-293819@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 06/13] phy: qualcomm: qcom-uniphy-pcie-usb3-28lp: Use
 bulk reset_control API
Reply-To: sashiko-reviews@lists.linux.dev
To: "George Moussalem" <george.moussalem@outlook.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261231-ipq5018-usb3-v5-6-487dc1ef1241@outlook.com>
References: <20261231-ipq5018-usb3-v5-0-487dc1ef1241@outlook.com>
 <20261231-ipq5018-usb3-v5-6-487dc1ef1241@outlook.com>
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
Date: Thu, 31 Dec 2026 09:53:05 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] phy: qualcomm: unused variable ret in
  qcom_uniphy_pcie_usb3_get_resources()
- [Low] phy: qualcomm: qcom_uniphy_pcie_usb3_get_resources() accepts
  empty resets
--

commit 62fe26029406d072d797aa0ca88605c3fab81bc5
Author: George Moussalem <george.moussalem@outlook.com>

phy: qualcomm: qcom-uniphy-pcie-usb3-28lp: Use bulk reset_control API

This commit switches the Qualcomm 28LP UNIPHY driver from the single
reset_control array API to the reset_control_bulk API to prepare for
managing multiple resets.

> diff --git a/drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c b/driv=
ers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c
> index 701c7e886a9bf..2531c1856dba4 100644
> --- a/drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c
> +++ b/drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c

[ ... ]

> @@ -176,19 +177,33 @@ static int qcom_uniphy_pcie_power_on(struct phy *x)
>  static int qcom_uniphy_pcie_usb3_get_resources(struct platform_device *p=
dev,
>  					       struct qcom_uniphy *phy)
>  {
> +	struct device *dev =3D phy->dev;
>  	struct resource *res;
> +	int i, count, ret;

[Severity: Medium]
Is ret unused in qcom_uniphy_pcie_usb3_get_resources()?  This triggers a
-Wunused-variable warning and breaks CONFIG_WERROR=3Dy builds during git
bisect.  Since ret is only used later in commit "phy: qualcomm:
qcom-uniphy-pcie-usb3-28lp: Add support for USB3 PHY on IPQ5018", moving
its declaration there would keep this commit building cleanly.

[ ... ]

> -	phy->resets =3D devm_reset_control_array_get_exclusive(phy->dev);
> -	if (IS_ERR(phy->resets))
> -		return PTR_ERR(phy->resets);
> +	count =3D of_count_phandle_with_args(dev->of_node, "resets", "#reset-ce=
lls");
> +	if (count < 0)
> +		return count;
> +
> +	phy->resets =3D devm_kcalloc(dev, count, sizeof(*phy->resets), GFP_KERN=
EL);
> +	if (!phy->resets)
> +		return -ENOMEM;

[Severity: Low]
Can this silently accept an empty resets property in DT?

Previously, devm_reset_control_array_get_exclusive() returned -ENOENT
when no resets were present.  Now, of_count_phandle_with_args() returns
0 for an empty resets property, devm_kcalloc() returns ZERO_SIZE_PTR,
and probe succeeds with phy->num_resets set to 0.  Using
reset_control_get_count(dev) instead avoids open-coding the lookup and
preserves the -ENOENT error return.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-ipq5018-us=
b3-v5-0-487dc1ef1241@outlook.com?part=3D6
