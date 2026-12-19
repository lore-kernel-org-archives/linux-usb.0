Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662679;
	b=t2J961lvBZu04ehtZ5K4MwZLn1pRn81hzFwBaoxaPSK3WH5Vlm/BhcTQTu7Yy2mY45Bg
	 c7qUnVxPRnZyDsuoheLRtxlTjOobc0zsPC5IDZZ1fNLGanfgfpyHAPP0EZb+eB8Oh6Q3G
	 rJSlH5SDlFCE7mcRzZiVOdrMueX/6IWR0LjHwFeGHatM7nWykEeaYrUrbcXplqFRs52vo
	 lQKBk7sn1d3IvcqxS/BJup6/KZoKmaUFqqYWR3fUhrSowPN8q2HbaMI7/YuY5Xsowikr2
	 ou0mdH68HXzyeg1tTob/5V7p//8o7pEE9gF0S5PpzG7GYgs0ajKNgo/oedsH971Yr8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662679;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AgD1eE/kxatYElcW5hIhpPd6Uip/gTCseF1H9jgjxII=;
	b=MWBRqFTOtxIdIDYN5d6IBhz1Rmg/BTWaTITbTgO0386YMz8ZoVSdP/omJVBqSpQqxx80
	 lcfQIgYr0cWIeGzHMmhiMt/qzgo+1Mufb+ypqJDld/d5briX9PvRajTCq2gyCaOkMYgYB
	 +jAGn+eDU3Y3hOhhwFFoDECHDNpyIerfVGucAxjJb8F8f5H6+dVSlAzJPXs0W5BhTDxxC
	 f4vjaNt+MDR4stV/GEZYt4UHTuv7l7PJp/8jWv7qs1HrrIg/wDFV4uuF2Bq1bwLWmXPwy
	 t+60zJ6QW7ZsSdPyX4jmDK2l8TRhezhXZyPo+siEfGaf9wssyF6J6H+0E7YHZP5NYFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dZqpO/xu";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3598606A336
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 06:44:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZqpO/xu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FA5F1F000DA;
	Sat, 19 Dec 2026 06:44:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797662679;
	bh=AgD1eE/kxatYElcW5hIhpPd6Uip/gTCseF1H9jgjxII=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dZqpO/xuGWDudTJx13AFLZaQzXbUngo0yMwyAPUYjV+3mSewtmdHOF6JsaYVXf0ni
	 bGphhuPZKADApW/QaWFt8mqecd+QCIp4YURXMtrbxMKqV+X5h8JQJIhhh36+W/GquO
	 O36mim7xPurdFMcXbNIvyutdk+8qWNpHvEPha7gm9UllbiaHKLFcFJcsh2XEcCbztv
	 1ebBRXLw445II9+/b3N9k1p5/pLw07l9gtX/fvcgcXqMigRGKShujP3s0jH7/XDdkp
	 x6s/Gv3IGBLFDWbzTgfn1OBDGK3O3Dgh6pnc3UQ1InTwgHE+GTprN7mVtOZsjhLeOw
	 8Zw4dA6W7SiWA==
Message-ID: <sashiko-outbox-279136@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/7] usb: dwc3: Synopsys STAR 6887553 soft reset
 workaround for Google Tensor
Reply-To: sashiko-reviews@lists.linux.dev
To: "RD Babiera" <rdbabiera@google.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261219062115.3928958-9-rdbabiera@google.com>
References: <20261219062115.3928958-9-rdbabiera@google.com>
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
Date: Sat, 19 Dec 2026 06:44:38 +0000

Sashiko has finished reviewing this 7-patch series:

- Patch 3: no issues found.
- Patch 1 ("usb: xhci: Add platform hooks around the host contro..."): 1
  potential issue (1 Medium)
- Patch 2 ("usb: dwc3: Add glue hooks around the core soft reset"): 1
  potential issue (1 Low)
- Patch 4 ("usb: dwc3: Split out and export dwc3_enable_usb3_sus..."): 1
  potential issue (1 Low)
- Patch 5 ("usb: dwc3: gadget: Serialize SUSPHY in exit against..."): 1
  potential issue (1 Medium)
- Patch 6 ("phy: google: Add USB3 API for the STAR 6887553 DWC3..."): 6
  potential issues (1 High, 4 Medium, 1 Low)
- Patch 7 ("usb: dwc3: google: Add STAR 6887553 soft reset worka..."): 6
  potential issues (1 High, 3 Medium, 2 Low)

Detailed reviews have been sent as separate replies to patches 1, 2, and
4-7.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219062115.3928=
958-9-rdbabiera@google.com
