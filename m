Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069454;
	b=mT/5QTaZxpeaYQsSTON4nYkCVSF5CgG2gl/uOXD4ymC0WCoUT8iJhKnPdeyytYWZ8rBc
	 j+cHWdmSQ7oCoTrgLz7SXySQq9PnEdynChQxmmGskF1tE0IYbyJ1oi4hA6fAl6YDX66T4
	 5txTk66EU4xNcIRaLHDeI3MruoHaJOQw3/RH2fpqunz+MrcwLL28Qb0KU+SG1at1bjyGi
	 lYq69zbutlMzfBU4+QL1OmRT3N0e52IlaUf9HSEGCXdGAPyooO0hl8wAT7T847/IpPtIx
	 G+nwUkEV/TMA003k9z40KW7DJU2jdeeKZPrPxsa249CaTc1bGsCh4YSQhMDWbNbzwig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069454;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=K1Pn6sOFS+U8nMYsqA5tZTrAkVB7veLIh8p/8IJnhNE=;
	b=1c0rTRFuSZ5Yccuow9+3FLOyc70vqoduJbL7L3sbAA2pX98/i/CW/aYe7QKD1ruyxX/T
	 FBXcme/U6Xjv+sV5MUWjeVziriipVSteJiyrqgIj4bGiOLX6FLBp1CZXaubJwgZ9pnTGN
	 561k3IoxubvHCUVs0QR58seGfy0SZ7zfQtga+MzP7D047L+MF05xNsvVKpPHTO3JrA49q
	 XjxTuJUNLnzCaCvAnj1uau4tpJIvxu7u03gdeVlYpwiN5LQSo4J70zq4xNIZ9tnT9nHE6
	 JaXEkYLG0ofKuFejt+NLU/UvsDlDva63oe67X8sEMtY5yx91Ka35uogjO+e5mzqFiqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VviqItp4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04CB5606A325
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 09:57:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VviqItp4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC7F51F00936;
	Sat, 12 Dec 2026 09:57:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797069453;
	bh=K1Pn6sOFS+U8nMYsqA5tZTrAkVB7veLIh8p/8IJnhNE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VviqItp4QNf/BCTKYafkinJVBYhPj9URHqo4R1+PUwlO11lOFBsNw5d4PG+0ypuKp
	 T2NQC76ATftGYJ7OsQYYfHr/rjREZ5KMmf0e1NUFHIM5L9RhJM7jptgysHjtrOuWtr
	 PlmWH23ZKWBZLwvuoOoZ38pFicc9nopB4WTq+ZVEHtoLj+x+BMZKJ5GOrN97rjD7Lr
	 pZtCLSEs6Ur34dCBKQ8ntDxjl6sZBawWcjC85GE750QOSzXpm7Ogf4uv1jfofol6KZ
	 nr0BRl0L0CW7tnr58URaEDH7hSyYc0/MDZjxWRljFyCL8vcMQExcR7zMOAeGmqgdBK
	 CdArHPHUqWBwQ==
Message-ID: <sashiko-outbox-265339@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: r8a66597-udc: free the IRQ before freeing
 ep0_req
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hao Jiang" <haojiang@stu.pku.edu.cn>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261212093215.2755006-1-haojiang@stu.pku.edu.cn>
References: <20261212093215.2755006-1-haojiang@stu.pku.edu.cn>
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
Date: Sat, 12 Dec 2026 09:57:33 +0000

> r8a66597_probe() requests the controller IRQ with devm_request_irq()
> before it allocates r8a66597->ep0_req and calls usb_add_gadget_udc().
> When usb_add_gadget_udc() fails, the error path jumps to clean_up2,
> frees ep0_req and returns; the handler registered by devm_request_irq()
> is only released later, by devres_release_all() after probe has
> returned.  Between r8a66597_free_request() and that free_irq() the
> action is still installed, so an interrupt delivered in that window runs
> r8a66597_irq() -> irq_control_stage() -> setup_packet() -> get_status(),
> which writes r8a66597->ep0_req->buf (drivers/usb/gadget/udc/r8a66597-
> udc.c:1193) into the freed request.  The failing registration is
> reachable, for example, when a UDC with the same name is already
> registered, which makes usb_add_gadget_udc() return -EEXIST.
>=20
> We observed this in QEMU on Linux 7.4-rc6 (292ac9b693fa) with KASAN
> enabled, using the unmodified r8a66597-udc module and a stub platform
> [ ... ]
> no new lock order is introduced.
>=20
> Fixes: 0f91349b89f3 ("usb: gadget: convert all users to the new udc infra=
structure")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212093215.2755=
006-1-haojiang@stu.pku.edu.cn?part=3D1
