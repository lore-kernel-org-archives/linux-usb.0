Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797191781;
	b=24UCUV8Un3CQqkiGcBfnoHnbBtqB1Ss2iWvOLDKba8jUoI2/9punOzeF40MdppuypCrD
	 OFo1L3dviCeX9bOTWMYVgz4VXcX0jdI74lk4trNsT2MM6np0YsyJugV73S8GRXPcZYM2z
	 R2QO5JQBoM4bvjiiumetEsMpphlr9HGXkGY1VcnA6CXvFI+ezE/6DyWYaxEngfnbXVH4I
	 59daLa9LEAZcpw2ncZ124aFQU7CZ0OPsSYOydswFt5A+AombVR6RO582S1XxjHzavwhfb
	 aPRH0D03GaeD6HW3SugHEDjudN8gmdCGF8T4UE7JuAehscKnasYZ+FJkpzMtfPVUlsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797191781;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wWQjIEUyZQ3Q+luj9h2+5OocXwYTEJgzvyWFomxkCKk=;
	b=xwBlGjrGK5tofZl0/lVGIFcR0y2P6Y11Cq5dgUx32b147QNhqWK1CgkVcyDU3/Qm00Zy
	 fkHnlH6k45FtIJOdD1UJqCwsDlcj9J3YU5Zd6mJUxepoApK4gXkxoMQy5SikulBPH1t32
	 v3KAU6ecAQ085QJPY+Fh8qGLLLediD0tQf7aXPJfCUrYYn2TE7h8EnGFE2Ny3mOojLlwF
	 EFi7KNnal4ZcpQkNqGocxcHHd/Yw/hLIRtfqFcU9MHrZ/8BOe1UYDrSIzV8N+6vstN2BI
	 dOfUdLCzfyqwF/CVo1J/ZfiGHQX9TgxHbTEEElygFX0S3dfO7hQMZWTw5VDhiQZdRdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K0vxmZtC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CAD1606A31D
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 19:56:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K0vxmZtC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4719F1F00936;
	Sun, 13 Dec 2026 19:56:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797191781;
	bh=wWQjIEUyZQ3Q+luj9h2+5OocXwYTEJgzvyWFomxkCKk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K0vxmZtCZB0DNpbtIoSS4bMeBWMqFheSNyZEoZR2b1B86tJnh3cpi0z6e9vmHY009
	 8rab6IQvYFgov6HBWQdBoEG3c2mIzrTMPDfNYDqFu/obxmtd/VcaP5sk6RXxEPL4LF
	 7/LWThVqcOqVOWP/cm9AKg0EKCxiHcmWeyDHesxZFGJjy1G+sDU2KG40GH29OXcBYv
	 yRbSry/7m/0Arh4BBVx5YacFYMh5KpaG0l55NRD/kWGNzbsZre2veUgs1+RVMLGHUw
	 Vbiojgj1gq9qLz8GDTFQXxEW1HiOnczKO8x2COhSXm3DO4zGDLjKbUIZJQAHduIuGO
	 QeVwBBLeh4w4g==
Message-ID: <sashiko-outbox-267207@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usbip: stub: reject ISO frames outside the transfer
 buffer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yongjin Lee" <contact@marulee.dev>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <ecf6252f995c803b8fc34999f6f3082ca6a80674.1797187895.git.contact@marulee.dev>
References: <55435fd3-e6b6-4e14-946a-3764910ebf93@marulee.dev>
 <ecf6252f995c803b8fc34999f6f3082ca6a80674.1797187895.git.contact@marulee.dev>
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
Date: Sun, 13 Dec 2026 19:56:20 +0000

> The stub allocates the transfer buffer from CMD_SUBMIT's
> transfer_buffer_length, but usbip_recv_iso() copies peer-supplied ISO
> offset and length values into the URB without checking their requested
> range. The HCD can then use a frame range outside that buffer.
>=20
> On mainline revision 28a23309c8e40d651faf4cc3cc9b71458a11b987, a
> no-IOMMU QEMU xHCI test with an exported synthetic ISO IN device showed
> a peer-supplied out-of-range frame changing a separate guest RAM page.
> The test used a privileged observer to identify the target address; it
> does not establish unassisted address selection or a privilege gain.
>=20
> Reject a STUB frame if its offset exceeds transfer_buffer_length or its
> length exceeds the remaining bytes. Check before copying the descriptor
> into the URB and signal a TCP error on malformed input. In the QEMU test,
> the guard rejected the request. The check returns before stub_rx.c calls
> usb_submit_urb().
>=20
> OpenAI Codex assisted with tracing the input and drafting this fix.
>=20
> Fixes: 4d7b5c7f8ad4 ("Staging: USB/IP: add host driver")
> Link: https://lore.kernel.org/linux-usb/179705376184.2692759.183141327709=
48104007@proton.me/
> Signed-off-by: Yongjin Lee <contact@marulee.dev>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/ecf6252f995c803b8fc=
34999f6f3082ca6a80674.1797187895.git.contact@marulee.dev?part=3D1
