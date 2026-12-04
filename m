Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796367501;
	b=YZ4x2DRg5DjXDweA3I9/r5CyZ/lpSC82vN0s7HyzIdVFV3SrFE7+DCnzb3CtL2wEI4nW
	 tQi61PFIqHwrS2IaulhHA+diq6bnEi7ZrGFDnNl7h9/eN0ZfVbHqsYXTVXl/3y4EVzwoz
	 3d6iV8Blch0fNCwQT47iwbWpMeqm2B3ugsJiOqGdHmvPzpeOShrOfGQZs1k/HVgKnCBT/
	 Z9vOLQUBOH1PZALV3PMC4sNyV0fAw82+/hDfpoEtidPN/f0I2OjO5r2snbdfWVvdNm7UZ
	 CkxRKVkE0887ByWB8aSX6z+boaC1bBF4r9rSEcthkJB+/OAkbLa/r1lPnHc/aiS0Pzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367501;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=dHhHimZi0Go1gacZr09miYoHNl8lmE4yRIV0LR22MJY=;
	b=Al3sHgutPNIhdb+IzqKdfLy/0YoqWYmG73+9610GBBMjnWj26JuD80KeVr2fWdHvtSyK
	 p2utOJtzegMBN7ORwo2HpvY9pcWN02QRBOL0tuy08AHCka7gFOOJpaeOo8sW1QuPgdwZI
	 0jSmQTJgaVWHRPWuG0VA2b8ZhRfSJ58rc/yTkdtJxFOTuZQqqyNqtBJJtiIZDcWsezRgI
	 Izdt/Z6lz0Mt6elI9fq6fsGLL7bzp3C2kWLNZS/9YmBmNaSDpynN+l449Wc/SKv4a1rrp
	 cwjr/+zkwU49ukUuYzhDgg6/43G30LRUTOxhBdZFsCWtCwSmdH2nooScPqrunFZEhCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nHj1eRXC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F95E606A322;
	Fri,  4 Dec 2026 06:58:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nHj1eRXC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4D1A1F000CE;
	Fri,  4 Dec 2026 06:58:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796367501;
	bh=dHhHimZi0Go1gacZr09miYoHNl8lmE4yRIV0LR22MJY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nHj1eRXCBgl+7C4fzccFUAi5R/MKbs0Mi5tPveeiokuJAB8WEU3ZxCGvuP6aaOuBC
	 oeVLRJssg07nIpphq++40wr4SiOCbfltSpDFCtA75EpUiwMY0vGeTp1aqK/uWoSXD4
	 vpeOjhdsUN4RQeWXXubNHDPsaXuasF6VYh7m+hxcO9i/nBI+9MvhDqT3YmlI3lZrxp
	 kW3UjZ7fZcM3NZHRpmBLSjRSQNkcUfqpbnuvgayZyS6YyV2hC7jaKUZ6BKyjh+mWNp
	 zEic0Rkk1fyV36dVx0QqqgJCy/KzEN3AFeGZc17FIPUk33L/iSs5oSl8+mbzevmnrw
	 621Ac+v8lxoYg==
Message-ID: <sashiko-outbox-249268@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/4] dt-bindings: usb: ite,it8851: Add Amber Kao as
 maintainer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Amber Kao" <ite_pd@ite.com.tw>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261204-ucsi-itepd-it527x-v4-3-0aa4ee23c790@ite.com.tw>
References: <20261204-ucsi-itepd-it527x-v4-0-0aa4ee23c790@ite.com.tw>
 <20261204-ucsi-itepd-it527x-v4-3-0aa4ee23c790@ite.com.tw>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 06:58:20 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: usb: ite,it8851: maintainer email conflicts with
  MAINTAINERS
--

commit 9e4e3808cdf51cbf15632269902efbd2754cdd9f
Author: Amber Kao <ite_pd@ite.com.tw>

dt-bindings: usb: ite,it8851: Add Amber Kao as maintainer

This commit adds Amber Kao to the maintainers list in the ITE USB Type-C
Power Delivery controller binding.

> diff --git a/Documentation/devicetree/bindings/usb/ite,it8851.yaml b/Docu=
mentation/devicetree/bindings/usb/ite,it8851.yaml
> index 91e9e1824b078..370d6f7dced3b 100644
> --- a/Documentation/devicetree/bindings/usb/ite,it8851.yaml
> +++ b/Documentation/devicetree/bindings/usb/ite,it8851.yaml
> @@ -8,6 +8,7 @@ title: ITE USB Type-C Power Delivery Controllers
>
>  maintainers:
>    - Jeson Yang <jeson.yang@ite.com.tw>
> +  - Amber Kao <ite_pd@ite.com.tw>

[Severity: Low]
Should this email address match the existing MAINTAINERS entry for this
binding, which lists Amber Kao <amber.kao@ite.com.tw>?

With no .mailmap entry linking the two addresses, scripts/get_maintainer.pl
processes MAINTAINERS first and deduplicates by name in email_inuse(), so
ite_pd@ite.com.tw is silently dropped when querying this file.

Either this binding should use amber.kao@ite.com.tw, or MAINTAINERS (and
.mailmap if the old address is retired) should be updated to
ite_pd@ite.com.tw.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-ucsi-itepd=
-it527x-v4-0-0aa4ee23c790@ite.com.tw?part=3D3
