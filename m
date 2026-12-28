Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798433857;
	b=hBFaanrJtheIFKgjIRl8TRHkrPiYQR3ocnMwvk76Nr51q/seaAS6kzzijpjwRcnk7MSd
	 bpAxUUUN3lIWEM2vqHKkbT9bYXDSsEFTZwMwoCkdd1D81u8uLxchkgLbYjyRKfmWvyWzK
	 uAK9xMbXbxYuCeJgunkbFSFwJX31/YODI0AJPU/HFM+djM9d/fnE1t+f0pPNUQOwqk9J6
	 jL7Hk4eD4Y8wYdQgdWr5ltMzEuJ7Mc+ySfbGOwX840BMQ1i96PJ5aTsWH0AWcEZ78Ob/K
	 DFjZBZcsEehue3ZHel2NjbW6LZ8dW4Md4ObL+zZW5t6Hnpxs/9CTc6+DZA2wyiseMLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798433857;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mVULKisulOo/wFyJdtCpFfFQRZYSJPRmDYyPwH9Y+JY=;
	b=i6PaDm25ppVQHyyez0FbhbhbtiivhEgzRJGoduQJawdMfui4vaI58B+0p1Hgoi/snbmG
	 bTf8ZJT+FCeQ9wNZxV1q07J6Wo2cf7xjFxQxpgEikVbzb5gO+wXW05lhIwjQXyU2DKCYE
	 SFI9fKAPvMQvfFehKB1RnrQzm8GmooiStsr5Zinvsp9XXg/rgGKBvNT+qTt1lQM7jnVKd
	 RRaTMI1G+UVAJSDpsbHwsr4cLm5/R1tRkI5sORgpr8W0XHbwCN0C5aM9z0tnF62/VJNMC
	 KkNSlK+aye23Kyv5rtJp84ZTeQxg4/y6l4jTCpsia3fwnlL8sqSQ56UzNglGv0t/pvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CDdpu6Yg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B496F606A31F
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 04:57:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CDdpu6Yg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3366E1F000DC;
	Mon, 28 Dec 2026 04:57:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798433857;
	bh=mVULKisulOo/wFyJdtCpFfFQRZYSJPRmDYyPwH9Y+JY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=CDdpu6YgJHtPnHcwUiHaYCB17ORUAtBh2PaKoFL5JY5xKP3pj8DszzlMfDjA5kUKy
	 aVgilkEbVPbGUyXUPSuUM1jNZ8FDo4uUNLoDPSePiCuhGsxFKvNF1v+NEA7eMrOanM
	 4oR4wIGDzCX19xxGsYkonSFKSbzGYT2oaTjQLL2d1X5Ur26u/e8SbWvOAk3UAtOzNO
	 w8nmC7tBwF5S5ej4WKYDx87tp2X1Jid9C61tJfhxxq7w/NRN+AEB7k4o1SIFpMVka2
	 ifE6YcqEyERqCcoUm/94ZoVCvLGp6GmbkpVB1fRwiqRRXL8Or6iByuBga/Onc5+4lQ
	 fy1Ak2bRdCeFA==
Message-ID: <sashiko-outbox-289986@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: xhci: zero immediate data buffer before copying
 payload
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiaming Zhang" <r772577952@gmail.com>, linux-usb@vger.kernel.org
In-Reply-To: <20261228044747.2494494-1-r772577952@gmail.com>
References: <20261228044747.2494494-1-r772577952@gmail.com>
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
Date: Mon, 28 Dec 2026 04:57:36 +0000

> For small OUT transfers of up to 8 bytes, the xHCI driver can place the
> payload directly in the TRB's 64-bit buffer pointer field using
> Immediate Data Transfer (IDT).  In xhci_queue_ctrl_tx(), a local
> variable holds that 8-byte value:
>=20
> 	u64 addr;
>=20
> 	if (xhci_urb_suitable_for_idt(urb)) {
> 		memcpy(&addr, urb->transfer_buffer,
> 		       urb->transfer_buffer_length);
> 		le64_to_cpus(&addr);
> 		field |=3D TRB_IDT;
> 	}
>=20
> When transfer_buffer_length is between 1 and 7 bytes, memcpy() fills
> [ ... ]
>=20
> Fixes: 13b82b746310 ("xhci: Fix immediate data transfer if buffer is alre=
ady DMA mapped")
> Fixes: 33e39350ebd2 ("usb: xhci: add Immediate Data Transfer support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jiaming Zhang <r772577952@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228044747.2494=
494-1-r772577952@gmail.com?part=3D1
