Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619069;
	b=XnpymQu6/kQR9ac5zT4oGqgrFFm6nkUVW+x2EYtV7vvwtTRBCPdsLEeKxNejvazwhNVJ
	 fa/m2Y0SNunCz8uh4GwGUIlIBj4T9saMkp5KCugiZHVs+egotA2wKh4cYdIabCrnJG7tv
	 l1OH93mmPnEOTlDUz/3teO5kEBOikB7DLEmfv2YTMxizd02gLAiSFFWlRNV8/aec4/0RO
	 /EIrxT0Sd1bkkwRzZMe3tJWCH3fQ+oS5e0RWV3Sicd3ai5wcGqt6XSWBLQZmaKUWSPWHG
	 s3d2z3e/QUmLVzeApLR97W6qEc0a3WDwEZBTXI8Q7eO1C0TdHiYsZUrXAEzYG6lH7AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619069;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OQ5nW1B7weo5qDQEALKwAS8l94w/HOkV0lwQKDxEfwQ=;
	b=5NIy6Bsbd8rA+N+YECyhJUatnYQ+D6biEMMthtw8JahilkdxUgqOuA05rvKE0QGj07lW
	 Iv3IeQTPsNhLvDvuu/nDbnbRGMj+84ZKtQZzTqwSGrZ5rCIKczihmwtv4vuMEi6YZLNB0
	 UZhzooKY/EjoZ62sUnMLcFfrR6k1fAND22w+AbF0uCTCOe0V2IlF9wLPeCZS2XJhNVmR6
	 Pu5+za9aPaGtHQwiVR6sKAa9jsuhZQ0dCrn9jwiPGOVRsbDPOZfzg4omwVoK2pWyOSWCv
	 6Y7aJZaIRV4a/m/9WId/Fhudz3Wz30kW1qqIumXPPjnM9anN2BokCjoBKxg2MaoodVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E0Wwedzb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EF94606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 18:37:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E0Wwedzb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3726D1F000D9;
	Fri, 18 Dec 2026 18:37:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797619069;
	bh=OQ5nW1B7weo5qDQEALKwAS8l94w/HOkV0lwQKDxEfwQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E0WwedzbceODx6quE19cPvSZb44YqFES5ix6U7+vhffuSD4OBiDCzi8mTBWDggSjw
	 1rT4cyqNcoY/IxOfGhBXk9G1a/huegdYxvF7tX0cGiIzzKmneEQD86I4gZrR5anQyq
	 Oq11t9iqxD9f7Numta9huiM0hfGKA6B3IjO4Z+9FJmilu3Kva2D3ak8X206dE2lrmQ
	 d7IbXGLY1Tjz1xsB7Fs7hSyh0/ZLJQ84plxetiu+nquWK0+9K9PO/Hc3bXOHJnX2mO
	 8KoELuQvgVY1W/THi8YhYObV0ME+ndbLm6r/kuE5BD5Q68pOylr/guwR31qa/r28CT
	 7X7pVtxCTflnA==
Message-ID: <sashiko-outbox-278404@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/5] usb: dwc2: gadget: write isochronous descriptor
 status in one store
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vadim Yuzifovich" <vadim@yuzi.co>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218182422.49650-2-vadim@yuzi.co>
References: <20261218182422.49650-1-vadim@yuzi.co>
 <20261218182422.49650-2-vadim@yuzi.co>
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
Date: Fri, 18 Dec 2026 18:37:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: dwc2: gadget: missing Fixes trailer for commit 729cac693eec
--

commit 132e0ff9ab152750af74be4a85afe3e026f9195c
Author: Vadim Yuzifovich <vadim@yuzi.co>

> usb: dwc2: gadget: write isochronous descriptor status in one store
>
> dwc2_gadget_fill_isoc_desc() builds the status word of a descriptor in
> place, starting from 0. Buffer status 0 is "host ready", so until the
> last step the descriptor reads host ready with a partial length and
> flags. The core can read a descriptor of a running chain at any time,
> and after a BNA it keeps polling descriptor 0 of an OUT endpoint.
>
> Build the status in a local variable and store it once, after the
> buffer address, with dma_wmb() in between. Do the same for the host
> busy initialisation of the chain in dwc2_gadget_start_isoc_ddma().
>
> Clearing L on the previous descriptor stays a read-modify-write, a race
> that predates this series and is left alone here.
>
> No change in behaviour otherwise; this prepares for restarting an
> isochronous OUT endpoint after a BNA, later in the series.
>
> Signed-off-by: Vadim Yuzifovich <vadim@yuzi.co>

[Severity: Low]
This fixes a live descriptor publication race introduced when commit
729cac693eec ("usb: dwc2: Change ISOC DDMA flow") switched isochronous
transfers to a single concurrently filled chain and added the two-store
host busy initialization loop in dwc2_gadget_start_isoc_ddma().  Should
this include:

  Fixes: 729cac693eec ("usb: dwc2: Change ISOC DDMA flow")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218182422.4965=
0-1-vadim@yuzi.co?part=3D1
