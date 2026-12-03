Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309654;
	b=OIdSp5wlzTXkGGmu+9xXqjkSHDhV4faCRBC9ZkZfRHGl6gM0yrYe3OSTP2JPbnq2E/aM
	 Z0EQ+aSVxx0Yy4K3Ry8FBFOkK2xKZKYtyHLEbPpv2Nn9UaQnuH++e1qxzXPNaMnfJDv5p
	 UQGuWcD6W52wWJKdk02Xyl6rFiH5bpTKDbwsuzG0+odLUzhek/U7O2mWJMeCzGtCb4wZc
	 U1RBq0pbuGjM+FxLUEw2qRcMv4tAVkYQStsi3osjtB7KK6KuvTPHjB2KJGhsvvxk86WKc
	 gx9Njxwq7NfMzFB8/qAUEqvMhJRIC2T0NosdnO7IgiOVmRYMlr00leu480+lFsHhofQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309654;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=c230qD7u4RkzC/dnLuSs5keydjW/rJSyNk4/PTV2sf0=;
	b=tif7je70xRDYmn2Qcg5+17B7SRGaEnvh2HIG5cJJzVxzz2/ayyVurshHeRmd5Ro/JDsF
	 3ecrHcTp53cZaPJbJAiT+JqzI5tbwVHk9PimYfS1XdV5GbA6lN+L76jd4hqM4lqPL3WBK
	 dwFy0MBiKwwGR1OOIsnfczZK8deGCJaboRhtwvTm/aAlUIbcBtdYZZL/KfS+AdGgil97P
	 KyQsJO/g+/e+pqkIn3AmlfLGX254c4dv5XdenP3E3H8TZPYR33tkbTbKvkD53/qytlYuT
	 XewQX+ABT2GbjGFRD4zop7jjw9BNjb0dj73aiI3tucTIpWlH30L3FJrzVV6bRvhj5cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l4u9XRCz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D66D606A322
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 14:54:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l4u9XRCz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0889F1F00893;
	Thu,  3 Dec 2026 14:54:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796309654;
	bh=c230qD7u4RkzC/dnLuSs5keydjW/rJSyNk4/PTV2sf0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l4u9XRCzGE31fdSgUQiG+ge7uT7+m1Pd5cEW6GyLCsVSxnWnfNberxwIZByhECeYl
	 5RRx2wav3Q30Vfwu5yH9bbglgwFb6Snrz597W5iq4tLahVlV4J/mikLWTsjX+cIRjv
	 b3Qo95w5T4r7plMS76Tp3bwITaFyG0/r6RX8l1TG9dO1wWL9GW+6qOXBFH41SvO2ML
	 UKkjIbwXPMtGHN33Tjt60gwvGs5z/Ipdk3bwOD3mx34fmeYGjYg1OE2S6yR3ft+JBU
	 0ujZ8MBHkEmkPNH66EQQDlQOqmyrQfcyIaSO2JloR3qepgs1PfLfPmHrk9NKyAHhYS
	 xE3pyusO33J1Q==
Message-ID: <sashiko-outbox-248024@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 12/12] usb: xhci: rename PORTSC field macros to xHCI
 spec abbreviations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Niklas Neronin" <niklas.neronin@linux.intel.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261203144244.1680587-13-niklas.neronin@linux.intel.com>
References: <20261203144244.1680587-1-niklas.neronin@linux.intel.com>
 <20261203144244.1680587-13-niklas.neronin@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 14:54:13 +0000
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
- [Low] usb: xhci: leftover (HIRDM) and (BESLD) comment suffixes in
  xhci-port.h
--

commit ede0c330cbe2f7e6299b961bb18175f88934c294
Author: Niklas Neronin <niklas.neronin@linux.intel.com>

usb: xhci: rename PORTSC field macros to xHCI spec abbreviations

This commit renames the remaining driver-specific PORTSC field macros in
xhci-port.h and their users to their xHCI specification abbreviations,
and drops the now-redundant abbreviation suffixes from bitfield comments.

> diff --git a/drivers/usb/host/xhci-port.h b/drivers/usb/host/xhci-port.h
> index 3cb28394be3fd..46975524a7fea 100644
> --- a/drivers/usb/host/xhci-port.h
> +++ b/drivers/usb/host/xhci-port.h

[ ... ]

> @@ -169,9 +169,9 @@
>   * Fields are only defined for eUSB2v2 ports (HCC2_E2V2C =3D 1),
>   * otherwise the whole register is RsvdP.
>   */
> -/* bits 3:0 - Rx Data Rate (RDR) */
> +/* bits 3:0 - Rx Data Rate */
>  #define PORT_RDR_MASK           GENMASK(3, 0)
> -/* bits 7:4 - Tx Data Rate (TDR) */
> +/* bits 7:4 - Tx Data Rate */
>  #define PORT_TDR_MASK           GENMASK(7, 4)
>  /* bits 31:8 - RsvdP */

[Severity: Low]
Should the (HIRDM) and (BESLD) suffixes on the PORT_HIRDM_MASK and
PORT_BESLD_MASK comments right below in the USB2 PORTHLPMC section also
be dropped?  Their macro names already use those spec abbreviations, so
keeping them leaves the comment cleanup stated in the commit message
incomplete.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203144244.1680=
587-1-niklas.neronin@linux.intel.com?part=3D12
