Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390070;
	b=KWWHxOTqrnIH7L4C8k6gVYePVht3TueXnN+TviV8NWqbcGx+yDAP6mJF6+MYQFlE5igK
	 0pMkil5bqUxuXWMjnd9PN47H4Tad8NSUhBEuIwfcgTNFNGcvCO88MpcFAuW8LS3TU6B/t
	 FbDXRWb6SKxtzfDBTEzgFR4Mg4935xCdtqzZart9TXxhqikM7IXVl3yw2dpNsuBCpcWfP
	 wHCo7cYcqjthiu2uGawjeh4LPwUeLiVD0J1xewXv5XkSBKCRO1q+Li4lmMnt0R8yEIHVS
	 GEwEgSQwoVxsh6BiL7TGyqIDo2P3A4r2OBG0DrWQ9VsPmfdhoB/j14I3QfGhCG3HKPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=zFuSwCPBjynoN2gMdrL8UrImMEjmXBXuJ5nlBC4fdU4=;
	b=NhqP6bYd/1g/OB3gGsJqcCK7zZgiCfBtYHr7bAJ+OgMJ/5Gd5VUTAsNZgwd30v7CAChk
	 YblrxltemMIjWnE5AzctVPIrnPtWUuXb42haR2fg2+eqg1YsC7wdKFaGQVnmWaU19u4rp
	 XWvWKU0ps2zA0n7OEuM6n6YUrCseIZZopVLsw44Wo2KwNkXXXTRoZ8wIhIl/oG934a4Ds
	 GiKyvBXOzFbTrfG/+Su2X8F248J/rasXFuCZwapGyQ5rnVw/H18OxFF21WP2yU5/WnH+3
	 d5Y3kw1CR1fZ6ePAwKEyToj0TTvaY5uSk8Qox3kaO9jy07ut2ZWwgLYw8Uti0de9hQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kEPgZgwu;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E369E606A322
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 13:14:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E369E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kEPgZgwu
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so6276405e9.3
        for <linux-usb@vger.kernel.org>; Fri, 04 Dec 2026 05:14:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796390068; x=1796994868; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zFuSwCPBjynoN2gMdrL8UrImMEjmXBXuJ5nlBC4fdU4=;
        b=kEPgZgwucwCA1Yj4pXkJkKBwYD4xcbgbp4+HETwVQEt0hnHNBQ4S52Fb/BFSidEYS9
         gqc+Jho0DFqHHPpahuLBfEM9yQPu5sua9/6JayzDMgRkM2yT/hcJPJQdCIOwoWZ5d0kk
         WKtzzg1r99gLKWlBBbjp0J3s/F4IdWkTrIUhLE0U/jCjVVtyC4//UJAtwmUkfxwLCQzU
         EssnkJgcAtS8C2zjg1AhcgRfGxGnuGA5QYG9Vqem1cNHB8kPa9ooDr7zziV0kArIjWXS
         febgtbLmpWV1G2NWuYA7njuy+KuW2z3HBaucV75tV1hCFWBGd/AoNCgR1c5XrqQwbjen
         NeJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796390068; x=1796994868;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zFuSwCPBjynoN2gMdrL8UrImMEjmXBXuJ5nlBC4fdU4=;
        b=nZ5AVkmPYjGyA2xuuD9gzWA19sp2ZOQMPp51+Gwm39klruE17/THGEeu1j4IpjYd6j
         Is2SU9RzZqdsyRaPQYmNS/1p07spbDllo4L+Aoa3hUmmEVehFQnbChZY62Z8iX/syKwD
         fu/CKhcghik254SfzXFskaF3R991PnkFeJ0teh/nhAiwidMSzwhnOBSB3ncT5UbI5bgC
         u5Inumj8HGEgDjTM3CfMFkuPsvo05I6ujYY1rL35p9zDsZfWDXcuP664HywhUObGj0yx
         kLABtkruT6LIiTJ/xq3fRWCezEax04k/HEylTEvDH9WRnNJxpom/pt4AByjaquqQt/i9
         0W0w==
X-Gm-Message-State: APuU4Z9qiTwuxF+TDpxlQUytnh2dL3J5qRCPturfIKbj35r9pTaZ64vd
	gfwrcTHgOxGrIpTnUfvsB1o7i4MnFWFoUtl/dHczGxbbzuAldHPNRHrODrFLnnJv0KXhoWHA1ig
	6yxYWn+OQ5Q==
X-Gm-Gg: AZFdTZf6d4wMM9d3e2ILZUPJznxuQx62+73Aml3+bAnWwG3rg9ZvFGvAt93JKjtqMzg
	nNf/HdSBIVD8VqBM7/4iwVG5zagcT9M5vplpQrGHmK0uJXFQRL6/V4z0AbAH8XEw3RhL20KjUoK
	E7vhyDkbiqfyQVejf0VF2RKdL26O0160MjHv3IBkK5sV0nI7Mq9TP1bZrH299wz+fgIOyf3TW5J
	3zBOiezQ02HXY9AWgBPLVrFvRTe/rExYd+Ng4XPxgCjrhT5q3AGnUsssdSBFbriQZnLJDy0x+85
	nCZ5wyD2XVKAp1mryiLE4yUW2r5Umgm+MlIgyqCO4R5QL+R72JoYeTc+msUD5sqewY0uIvyA0Rf
	tFivpyOP2T+YLeVhTWmb0RcZU9Hgr2NAcZEyzH9C1VBXw91K7DmNHI6wBk629jDpLBW/NShpq0Q
	tkbsYFQT/9RTqvaTPrbcVastTvxbyBPoqNuqaqp93K6hS2JDwtm/FLqROW5tEC+39GiBbMX7n3Y
	kjeW5ai9HSDm9j1NqrfwPW8CSUfX5+I0wCdOm1ue+EdRO7O23Cw95+y+RK69NVc6VePc+dwGdYt
	klGBi5jjVdxo7qQ1VWwZOlwU4h+TOM9FNQ==
X-Received: by 2002:a05:600c:4692:b0:4bb:7347:d5c0 with SMTP id 5b1f17b1804b1-4bbeb8cf4acmr36410565e9.9.1796390068319;
        Fri, 04 Dec 2026 05:14:28 -0800 (PST)
Received: from draszik.lan ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a30absm156946265e9.10.2026.12.04.05.14.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:14:27 -0800 (PST)
Message-ID: <51ffffb6535a8401711a7f69df76e55390f0b4ba.camel@linaro.org>
Subject: Re: [PATCH v2] usb: typec: tcpm/tcpci_maxim: report BC1.2 current
 limit
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org
Date: Fri, 04 Dec 2026 13:14:46 +0000
In-Reply-To: <sashiko-outbox-249664@kernel.org>
References: <20261204-tcpci-maxim-bc12-v2-1-3c8ccacc9bdd@linaro.org>
	 <sashiko-outbox-249664@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-12-04 at 11:15 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can this single read of TCPC_VENDOR_BC_STATUS1 permanently latch a 0 mA
> current limit when BC1.2 detection is still in progress?
>=20
> ...
>=20
> Could max_tcpci_get_current_limit() poll TCPC_VENDOR_BC_STATUS1 with a
> timeout until detection completes, as tcpm_get_current_limit() in
> fusb302.c does?

This is already addressed on the DT side for gs101-pixel-common.dtsi
(the only in-tree user of maxim,max33359 / maxim,max77759-tcpci) by:

  arm64: dts: exynos: gs101-pixel-common: add BC1.2 completion time
  https://patch.msgid.link/20261125-gs101-bc12-completion-time-v1-1-8fed7a3=
a7f43@linaro.org

That patch adds `sink-bc12-completion-time-ms =3D <500>;` so TCPM uses its
existing delayed transition before entering SNK_DISCOVERY rather than
sleeping inside get_current_limit() as fusb302.c doesn. It is already
queued in krzk/next/dt64 (commit 9fc107eb9860) and present in
linux-next (next-20261202) - it simply isn't in the usb-testing tree
yet.

Cheers,
Andre'
