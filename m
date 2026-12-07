Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679604;
	b=JK1VgYRTh1+a+LHyPKCA3ebTq9BeGXxWGU5YOIFx9b1h1SoW0UtQOrvuznH/w8V6+e4d
	 G/YnXEOJ89pj3aey8iPub0e1yK802MZRVz3h6cEgj0TO0Cb0ytFVwbOjDvo+Kt0Boid97
	 OBCm0iBwbBkeMIinB7aCVKRXjQuygyhBUSq+55gH3fx1aoQKy04Lg7VsvQ3Iv68U5XtfF
	 6pcc7EUPdqqnvMBKuWTDQkTFw5xL/wuW+CTMKHseoszpElfknlXpeYdJ6wacUazEmJM59
	 vRPIbs2ZxYlrMOXcZaTKSu++8tdNc+SKqHgl1Un0iG0exkxLnXPdw+BLH24hgr2vwYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tJ2aS0uaDk/3MPW9nDZzxccYNwMhRFZFpMq9uzkXUWM=;
	b=nAuosp74/70X0/q/52YlVw4O60Vz+rguCsyNTQJ/8dUbi9BI7znlYw3IECXsFIZldCNE
	 5pHiMkcdf61fgyUYwQsKSDrgwpLR8DMU92zIw3q+pUiZyr/HOYnMFC+qsLbXYH1lVNNsJ
	 H1EY3/RaOxqjedtMIVwP5FnIR3hQCzxib5W4aAu4IvsIw6E48KEyym1ufEWxlXa5SZbaS
	 mCVX2ymPYAdKZHxcgabRu3hUd+u35Bi3XHpZ5I3fzhQSHodyuCOPnxMluauUIgagW3aW/
	 YLfSvRjR31pR69CpHgYb3VgjLaEGXga6XA/SixgNH2PkfGmcxNkQDRPlmkzV6CKiy7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OCpSExyu;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11461606A33B
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 21:40:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11461606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OCpSExyu
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386bd881d39so6939932eec.1
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 13:40:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796679603; x=1797284403; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tJ2aS0uaDk/3MPW9nDZzxccYNwMhRFZFpMq9uzkXUWM=;
        b=OCpSExyuELSnDpy1ewlU2j4+smk04S6VUjWHlnsOBbDd+NaypvVNgw2Oy8XLi9j83f
         NCGUCqpbgMUQnP/ay+xHURZ95R54PiXoAqL4iABHFuiI4iX2l6uSfQ45FAgJQH5K3L60
         RY9sypGyN/5+MmwyiTqfVHJjoB8u8LtDP65/pB7vtA51OY1wPpHAFQPTTIgcG229pMKH
         5XJBQtqm2LXOaDNa32bJp1j8qSSRNDHUhefArKJCOdhx+NMrQ7Y0RCplyL843F+fssF8
         hJIZtMz/nABgc7h2yI1FXxeM/OKfM4+4Rc+wJ+7uWBBBaKO7qaJjbYFwzi+kAdh+ckt9
         MIeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679603; x=1797284403;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tJ2aS0uaDk/3MPW9nDZzxccYNwMhRFZFpMq9uzkXUWM=;
        b=oREWtesvZWPkl4wLZPaL5/cfwQ7uRfGno/5lTHVdElYh+6urSyoOsH2mSrkRmtb5Nq
         cfyN7ns+gYCu6vZH8QRI6szXMUOOTPK+bvx61dUEGY/c7vEfxzkgCpUxkdNuqaxjGdV5
         RKe83GUG2kXFVVUAZV0TN3OB0SQ682Wmtykhry72XVoxL8YIbRE/fZsM9xoiLrvK/uyP
         lrrM1rlPXL4CgIGk/jEiOoQj47PLVN2ReoEt3P0H0ykHMGqTVKawoHG8xS/7sTlNeGc5
         6iyYNLignKuXICBvydUkQKCX9hQqTwTf11Ryw152qWyeZLNykb2VjJM8QtX/sF/bndMe
         E6Eg==
X-Forwarded-Encrypted: i=1; AL+hErFEjTboc339l3BD3JIv3wAvbv4VBEVQFqcpGLiMrNFMmAJUpsXio58OvuDYkL/RSFOkQBFKLxTJOh8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuL5scVaAQVNS6JsZX8rVBNn100hvNPXqPvPWdUmcUumC9SSd2
	7U/8jVes5CasAA0aYZkEoDuQOrimSXlTq12M8Gq/ho6aPi+sQ8bNc5Sm
X-Gm-Gg: AZFdTZe3jWvIhkwIljgkjs3iV7B5G4zSBHREI6W3ga1EQT65ZH5wP2D3jWk3zvPrjE5
	tusrLI+Gh9I588JtmXk2RyONg7YLI5VqDQPIR4/PDrTbHU7qaNazJLWthip+3Ll4KCdfQUKvtSk
	eeZH4tZ0d3dUbXi+5EGdD9+akYlKDv5vzLqtfbCM2+3EBkImfXXgG+IrZDGLy90S1EtmmhybZxU
	zRUpwM1d+VYDNZW4lIGoi5z2nlhNTdsuPFVG02zwKWUGR/ptJcK6kKAGUfrXQdBH4896cWs+mlo
	1Z9GxnF38bYNtnn76rbfcTNrE1RlDv52dAC6JkH5LfiMucKnt0GbgY2MdeN4qKb2f7K54kcX8TG
	1PfcGrNUUuCbfXMua+UXCyC+iuraGHNP6zvrOBZeS+bZ8ystKaqNjZSFAN8u8qT/xFaxeCkkC3A
	BJZXVHt3hrhxI+VPNiSipXbW/f7zyi6U3MhE2gTmkF1qc3+oSJB4/yfkwCWQISVdsGNzfXDADI5
	DD34MLR+Tp/fP3DMx001UcYVzqNesgrG8h7qHBa/A5sNds3LxUvNq1x/eewvGHaTB9zOUqZgn7u
	C8ObhYOqHEAW9t6pDM/aVhA71Y1xXx3SbpLNcsDmJWuzloSAUER+v+5T24LJ5ZbssVNu3wZG0wM
	kNXVXEp72JG0AFrTd1p6NChXVjWX90RFbBouO4Sh5R4bvGidd
X-Received: by 2002:a05:7301:907:b0:369:f291:49da with SMTP id 5a478bee46e88-3875219bfc0mr12341689eec.40.1796679603141;
        Mon, 07 Dec 2026 13:40:03 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:5d80:1c2b:a0eb:d0c1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm52743596eec.21.2026.12.07.13.39.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:40:02 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Rob Herring <robh@kernel.org>
Cc: Alastair D'Silva <alastair@d-silva.org>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/9] dt-bindings: phy: allwinner,sun50i-a64-usb-phy: Add Allwinner A733
Date: Mon,  7 Dec 2026 18:39:32 -0300
Message-ID: <20261207213934.315664-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207203810.GA3287559-robh@kernel.org>
References: <20261130011623.3475209-1-alastair@d-silva.org> <20261130011623.3475209-2-alastair@d-silva.org> <20261130112408.47846-1-vinicius.eduardo.pedrosa@gmail.com> <9b3dc660c6848fff732409000070a22643a5a593.camel@d-silva.org> <20261207203810.GA3287559-robh@kernel.org>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Rob,

On Mon, Dec 7, 2026 at 02:38:10PM -0600, Rob Herring wrote:
> No, Vinicius' series should be fixed. We don't want incomplete bindings
> nor patches that don't apply because of dependencies.

Agreed. I have a revised binding that keeps the D1 fallback and
requires CLK_BUS_OTG ("bus") for the A733. It applies on linux-phy
next without the DTSI patches.

> Or maybe this is another case of needing a bus/interconnect driver to
> manage bus clocks?

USB1 doesn't access the PHY0 control registers behind that gate, and
works with the gate disabled on Alastair's OrangePi 4 Pro. PHY0 does
need it for ISCR and PHYCTL, as Alastair measured. On D1 and A523 MUSB
holds the OTG bus clock, while my revised A733 driver enables it for
PHY0 from phy_init to phy_exit. I haven't found a need for a separate
bus driver here.

The binding checks and the driver build pass. I haven't tested the
revised driver on hardware yet.

I'll coordinate the DTSI change with Alastair before reposting.

Thanks,
Vinicius
