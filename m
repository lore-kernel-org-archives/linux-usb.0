Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798231716;
	b=pYvf9kchOUf89zgc1L+4jAs/s2w+/zkJzMfwkYOZZD3gDBRoAKeD0h6FT7NUS5761sMs
	 a3Jog7lDmB1vbw82UV7EDbktyxuIcJNMoigjS78l66lKB1RWPjCINOB7+Xscd46uZHwY/
	 4l6NiifmVLUXAM15SrT4d/3tq9sHYz7lMv+ChuS8hYDJ/skSv32MV1WQsztW5LL9I2T89
	 IRSExIKFMgsImNnRB51pc8Zi0J3Y01XWHGo+8Z0vv5IXd46w9igWM5Xx+adOZjFc7yzNX
	 3lh4k/MrPywtVir6BiHr1t2OP8JTGmI3e2u98I46nZ4hQdGnxak6++owj3dIn6G6+EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798231716;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HiU47WYHhXTJD1Oib2VsHcqrRBoiP5J9nDfmQupjiGk=;
	b=XIDVWVQl/KTulLN2zwiqO/NeCRObdtd0oOcHvmXbZIutthdtKb6/TyipR45Az1+jTD/D
	 oSx32MJ1cTkGWXflE75HhyFQNV1obM5Zr7Qknnv4SsGLe9OziO3J/gYOZAynBK+5z3w/x
	 G4vVHbf85JaEdrRNNFQIDQFlt5cxLEwwYNi28aVgrOg+OP8MIG5TfqlJeDFEfXg2tSDjZ
	 mZYM3tMULDo+AdVOZmoUipzo8B+/yT9G9SfrEHdrspLzBushRal7VfUXGD6hcqdAFW5ry
	 B2A2xpNfAhuz4bkxLe91jH4kootRd4mujEYKk/Wnk26E73JhJCUUBWjNaGsSC+T/Nlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oNU0Szyh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7314606A31F
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 20:48:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oNU0Szyh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF0601F000DA;
	Fri, 25 Dec 2026 20:48:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798231715;
	bh=HiU47WYHhXTJD1Oib2VsHcqrRBoiP5J9nDfmQupjiGk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oNU0SzyhYhdB3Ri4nd6MEe61ubtoo1XB2GyYLQJKjuQydF4540mDj/VEoN/aarBQ8
	 8HAsGCcP/Ujbuju/kbBnO0y3RWA4MYjkfWuPzz9lr0QVA/pQZaWsvzSoZqqlGKLw+5
	 fjRIyCQt/hq41tvRxyd4qHLA36a4ngxmm/4z35nILWLLAvrpEHLR4RTmNYhZp5S61+
	 sO2Gt6Hp/GGuQNg+XIiS9VsBJIPouXwDBoeT9FDRZDWEsbpRDZQoQAzHMGaZPDY+iu
	 uh5/XpL1XKXFWjhPgMgnPLbQc2GRNzaagjxddgTzNMPvcAm6mBoTROXJ57+YESTaB6
	 5zz0mzW3mHk2Q==
Message-ID: <sashiko-outbox-288451@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/4] usb: gadget: f_printer: fix the requests lost
 when the interface goes away
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ibrahim Zein" <zeroxjacks@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <1798230761.5755-1-zeroxjacks@gmail.com>
References: <1798228699.3530-1-zeroxjacks@gmail.com>
 <1798230761.5755-1-zeroxjacks@gmail.com>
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
Date: Fri, 25 Dec 2026 20:48:35 +0000

Sashiko has finished reviewing this 4-patch series:

- Patch 3: no issues found.
- Patch 1 ("usb: gadget: f_printer: keep the io requests reachab..."): 6
  potential issues (2 High, 4 Medium)
- Patch 2 ("usb: gadget: f_printer: return the read request to t..."): 2
  potential issues (1 High, 1 Medium)
- Patch 4 ("usb: gadget: f_printer: report the disconnect to pol..."): 2
  potential issues (2 Low)

Detailed reviews have been sent as separate replies to patches 1, 2, and
4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/1798230761.5755-1-z=
eroxjacks@gmail.com
