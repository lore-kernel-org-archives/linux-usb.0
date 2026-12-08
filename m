Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726583;
	b=OqGqbiZdtxEPz3RmJ/mXoFGvsuz3cXi6sjCgYGnCnbhPRzoUVz8YIF0GR5fjg3iYVN6M
	 NS43EA+RX8g8VkZrqtTOEffORD/T+L3TVKLfojYKDkgkP5pYxz7wU+HNTAFB7Z2aR8exF
	 v0AuXorwdP9XEDwLWRBCB55vPUphvyF+sImLyKTS0qTNcC6hDcBIUAdBDGN/GiDfndAZC
	 D/tVVLv3JAV513Lz21vFdTlf6IWmIsVBaW91/sPHjoi4VjQG73hXsRU5MoDIB7TsXZ5fA
	 KCmrM4yZVC6ooJLTU//dApRldya8+igQ1DF5SrQd9ScPx0VSTgMhOU9Ufj3oUcXw/3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3VkMz9tV9DuBAmJHJoeOTeP+tQH2UkhHPmaSVn3kDx8=;
	b=18dG0lTBCOLF2wgwh0TgM9qzEtYW2kPNx2PDSXG8tmDSXeMjltJlmV+Z4Sm+S4wWWThn
	 wk9fN1lQpWHyZBT+9wgL7GeL9L07KScOegIiOGUzEK/ECbGUXyEqFjjiAI7awek3BuDvB
	 fgfRI9EVoE1jvs/GoCwb6ciEDsVRcSd9wZnLT4+moYpGmYC8keTFSSh0QPjOWGcXn1nij
	 vgb234h7hYGMdDYMmyFs9lXBhbyzYnbTvfJ5B+oYIv11avTBFNHxVL6ykK4/LNkTCdnH+
	 mHcckWK0DOQQTQ4cI1jH4xXP5K7tcclQEPPKIpnZayysp86mvLVtU/Kj+1KXWowb2Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P3VmBrv6;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 285F9606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 10:43:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 285F9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P3VmBrv6
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-389b2887035so469325eec.1
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 02:43:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796726582; x=1797331382; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3VkMz9tV9DuBAmJHJoeOTeP+tQH2UkhHPmaSVn3kDx8=;
        b=P3VmBrv6RFamFopBrQIjIM5hnUodHOjOBkH0r6Z7tAE6nUMHe26P2iO5XJ3BdQbDEY
         LYrDQ/HfJWEkOIGom0vlkW1RHsvXkzrz6vewt2rmx0X1LZqoXt4D5A7LurJDFZKsx6Xo
         zVPiydTvaaAAnG+to/nVUDkRXUS1AWj5PibMLwevAb7n3WM58koEZfbNFX2MqnhKbsil
         0rxHnDdbB30tJxEeNzbf4J1fmEobWm/xf2KD2YvpGCR0QzcXEMTysd49N5qce38SRGLj
         renY0Tbp/OFepez1SiFPbEGF36libAhWEPfKgKuEw5CsB3i//r0rync1c2V7L9O5IXMi
         zYUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726582; x=1797331382;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3VkMz9tV9DuBAmJHJoeOTeP+tQH2UkhHPmaSVn3kDx8=;
        b=1xhc3UNYJ/tbOjrSCD1jgOFzeQJLIbhDiXB+l1pNa+qTlupZ6ecCEUqEIX6m2x4kBW
         WfVrp4pSeSTbkGjOxRImgDB+XRvzG2lWowqZE6N2m4e65Vu6FTre1CRluVXXg3m0UX4i
         MyH7teDync8lap/MuQ3kc2iklZH3iVOk2sD2aCLiWlfPEW+Sq51275IKURRrBaABk5Jx
         qW/HvLKMSUe+vwuF/g6cKZULNAL9raQLkHPD2L5MbWJ94pDImg0fNetE29poBqnzZN7h
         h73KUmbkMXI/uGrIIVfWRAv3dPlriq3cIJGMfhjUWUTrTRzBUb4V9arZlMBq/piehwb2
         ipiA==
X-Forwarded-Encrypted: i=1; AL+hErHkicdyIkbWDy4a/Cnn2c1HXEM3cBcOG4VxsHY+iP6C1HaWQGiu/O2miJc3XBmJmUtMR++RXIYtyqs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFErz39oEmN+b+6SqRZkHeCr+Rvpg/pEtXp5BUmbks9wKPggetK
	8gAyAl1dddahBVxzKxzL62HNhTYz8lwG68DatCjBF5nI+F03JgATUKnp
X-Gm-Gg: AZFdTZetpVlfTzfY9KKmBWCOlSS412B3/0VXQCMc+3HRoaGqr9VmFFR+o8gKz81rze4
	9d/nCkO17DGWtJzAc01Oa/RL7VVsFPNnEIeNvHvMeUT0cp6lZb7zbq+drrI+MzQSsFaRjYUY2p3
	sawEohUtsWwBoVPixk5lV19duNtOjqM8ZCIiAtHsD+iH5BVb1+THPGs4VbPFE9tCS5X9T3CRept
	tBlSvTUqU3HUTy899X5VGGzUMv22vGF7BoxOs51jVp23dgtznmF+td6epiRfTCmxTqpSx5+g2IY
	Jtsbwrq5qXsvL8qvd4igHBH0TczkMhmG8S3ZRTFOQ7q42Tnd+dzgHrFyRQAG9FUO4AWrCf0QuI3
	puBIaJ91nwDa+FNvGZBMX2AN1e0MmdGqSWpz11mW8pYi3Au5XufhG9xfkOVP8kqhz/J2LbRLjT+
	61eRZGHmO6ZlR6HVPmA+ZWDWSMBz7V3pWTVGfedBrqcxLd4lHGRGVAzw7xwdUkgQov6fSIkTpG/
	Yx5OsfExBEjQxh/gEHTg37JATWUNTIn6uy6m4RzZWkBJfe/BhlwUlTVI87B5E+Z0IF6yZcJw2x/
	i/phzO01JzmGSEHWx3DLiGgtocZdFIbkeYmVAALy5Cq+jARL7sbjWpYJw+p39/ohfq/V+zPeNEL
	/zbbENyxEz83aMLNftCwU2/NYJ2zmAteWMVmhqXqcOZDCSIHV
X-Received: by 2002:a05:7301:d18a:b0:36a:270:ce76 with SMTP id 5a478bee46e88-387521b6831mr13664355eec.33.1796726582247;
        Tue, 08 Dec 2026 02:43:02 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:414c:837c:494c:f447])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm51227157eec.20.2026.12.08.02.42.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:43:01 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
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
Subject: Re: [PATCH v2 5/9] arm64: dts: allwinner: sun60i-a733: Add USB 2.0 host nodes
Date: Tue,  8 Dec 2026 07:42:32 -0300
Message-ID: <20261208104234.386491-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130011623.3475209-6-alastair@d-silva.org>
References: <20261130011623.3475209-1-alastair@d-silva.org> <20261130011623.3475209-6-alastair@d-silva.org>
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

Hi Alastair,

On Mon, Nov 30, 2026 at 12:16:19PM +1100, Alastair D'Silva wrote:
> +		usbphy: phy@4100400 {
> +			compatible = "allwinner,sun60i-a733-usb-phy";

Following Rob's comment on 1/9, I've prepared a revised binding
(not posted yet) that requires CLK_BUS_OTG for A733 and keeps the D1
fallback.

Your DTSI already provides the bus clock. You mentioned in your reply
to 1/9 that you would keep the D1 fallback. The compatible in 5/9
doesn't have it yet, so could you add it in your next revision?

    compatible = "allwinner,sun60i-a733-usb-phy",
                 "allwinner,sun20i-d1-usb-phy";

I checked the A7Z and A7S DTBs against the revised binding on top of
Enzo's A733 tree and your 5/9. Both pass dtbs_check with the fallback
added, and both fail without it. This was a host check only.

The bus clock part of the revised binding follows your 1/9. Would you
be happy to be credited with Co-developed-by for it? If so, could you
also confirm your Signed-off-by?

Thanks,
Vinicius
