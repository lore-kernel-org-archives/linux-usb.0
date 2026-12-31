Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749507;
	b=z2CYwutCYNnlGH0LdtYRUxR0NY/qoe7KYkyjWj0kF9xJ7a5u2oa6NN0dJuRxgDu4bM2c
	 1tWxxHYp6bR/9gE5mhKgP9fyjmvQwBjAlGPMTxvakf2xDcFYykaUrGhKbrA169R69tQci
	 gUFV0b4CSIYLkfKbxHERkhXpNs2/zG3RDMeSXJ9nVHbrEQ04TdSAFF6w1ZicEXikHkz2e
	 5ysd35g1NO5pBoMjXP6AE5XVus0OLLCAXG6HB2HURaCACM8YS7Cf3TJcHWlu7BHBQdwsw
	 4nGBMwwEsSwmuatjTBtC6uRcJZvgPESVeTIHvSlLyrh3D9Zjb0ttGDuc3HJsd7DtnjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749507;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TljQWeH3WfobCQ5ztFLj1p09Xc/n/ABls6w7KCXWtV0=;
	b=LuknmvYTCqvOr2yxmXUbBD8QPp3R/yG6nBEM27l9vt0Dr08b2OaH2GUDF9kbKbYHeKtH
	 oajUq+qKTs8/YxSZ78liXax1HeDoRpYSuoo+sIknRD8V8qaPHFdQ3gqGD9GYgdYKSJ0Wx
	 +Gwy24ekrVmCNtHKfzRGdmw9z7moeTq3wdHH5f6uDhndwtKIEflwDlNQwkRdJvJHFxAt/
	 3DflV5bYO5nEQTPD5RH5X+PAHkl10t/Gbu9kaCEBScBIBjvkhegOsD1LlKCfeu+tpGRBt
	 dZYSQSHMAE0BupSceKEnlZjTw1M+amWDq6M0FfI0HlmJoeZfJCFGt8JBubgAWuJewOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EndhZBJm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 943EB606A31F
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 20:38:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EndhZBJm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 166151F000C4;
	Thu, 31 Dec 2026 20:38:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798749507;
	bh=TljQWeH3WfobCQ5ztFLj1p09Xc/n/ABls6w7KCXWtV0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EndhZBJmjlix/T41Qi4LnwRm4YzUrrS+duDTZROv7UQYvrDrZPRyU9UGdB6ypW0e7
	 CVgjSBv7+E3Hx/Al36kPMu+8z7nhX7GLxH1EExko1lzx6M32jUzedrB1cMD16NiXJM
	 AkLA4Vhp9KWDDovn0qDafO+mnVC0hjI1wixo67/DIyPHHdiueo4NrgoH5jcC6euzgw
	 YkMFWCVEuVIeHUqmOi+V0Pt/S48JWI0UsFJrJiECcbqijaXBymaGsfZVnzbSh4RXpo
	 yjGIWzlymFkCkqPOf9d6YkncfLoQPAi9Xb/fc6iQPaZr/zg8bSwLFNVRQs4Kht/T5c
	 0/Y639zAAS5hw==
Message-ID: <sashiko-outbox-294245@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: common: usb-conn-gpio: free IRQs before cancelling
 work
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuansheng Yang" <0xbeac@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261231203056.3227920-1-0xbeac@gmail.com>
References: <20261231203056.3227920-1-0xbeac@gmail.com>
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
Date: Thu, 31 Dec 2026 20:38:26 +0000

> usb_conn_remove() cancels dw_det but leaves the GPIO IRQs registered
> until devres teardown.  The IRQ handler can requeue dw_det after the
> cancel, so the delayed work runs after the containing usb_conn_info has
> been freed.
>=20
> Free both GPIO IRQs before cancelling the delayed work.
>=20
> Fixes: 4602f3bff266 ("usb: common: add USB GPIO based connection detectio=
n driver")
> Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231203056.3227=
920-1-0xbeac@gmail.com?part=3D1
