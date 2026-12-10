Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871946;
	b=EIGMWKnT/Y0ac1Mfbx6w973iUuSBuKTysObMKwOM4d3noYsQCKn2rd/+MWATnSmQESMg
	 JwibkK8Xkyg0dKWDulT85oFrx3RZUfNPPiCSkKJ4dHx/m0W5N1Lf/aOxsllhZfUlFBR4O
	 EfPWw2Elv8Tv4MajbtiFXAsfbq5Nx15t/gITwAOW9Z3ixupqtrX0hfzCnjynnslwiRsK1
	 M7Z0bYgOpeg0qYt2+9DLnNBL7+K+DvCpfeZm+MhPIgy+ryPCcMsqZFPDgQcOMlA7Bxyl7
	 i2vsvUBR2n+tH14gQtTNSsfWQQZS2TKRr6RG2ESS1pxjzi+UVjIj2F+rkOHjj1WQWLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871946;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KXZWo9zKk4kfAjYEw1FmnwSQulOAjT5hfjrbTKbxnJQ=;
	b=3/67X3U7mnx7PVrr2052psgW7GfsmAWPKH3vcpPntkePgJZ2BHdTLUB+k2bENZCLPqU5
	 dP4m9Lh8QxmLcnmd65452Meg/cQax5pausVDmj2a8txo26GcyAIFxyMz5yMNiDGL8fPuz
	 rBYHK7YOk3pv9BgDujeTCBBr6lcs6WSUmaC58VJFBWgtRwUbp1dl7+0Ht+mP51c9XJ0nH
	 hIqVhPUu7YWqxnW5PJhKHQEomnEL5n97Uhw9ZyxsPoB5fPa58SHQpw2pIgpVJNd10pSt1
	 emuZ19ZvzbPjdisYdNppI19z63tv1Rn7+bO6tbzXrtSGdGk2ex6ghABicb82IH9aIkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GdABwBjZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D394A606A323
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 03:05:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GdABwBjZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CCD61F00936;
	Thu, 10 Dec 2026 03:05:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796871946;
	bh=KXZWo9zKk4kfAjYEw1FmnwSQulOAjT5hfjrbTKbxnJQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=GdABwBjZ9qOUs0wkSTtX8hg+Osui/9RJhrAKR43fX+Ta1A9GEkkIe/bajaA4c7G4n
	 z2hAcr2vkTl5sd6RmrYBI2NaQFwcHx5N8y4CGmrR6oBuSWAvzIbIzPjncEW1pIaWT0
	 /IYsZYAjjXSy97OciM09Dzl8r61bdgUWC/XpQOKAr4TrAe81dOxI1Yx2H1yHTDtfwg
	 itEY0C5Dj/01stKj4OHOZPZtb2o71YfRP41XX9u3MSWVVMztUdhCRZQ9aMHGpjbZjS
	 9eJDz2XxE1lUN55ZjyCOKIJKaXJhq1SHnYUF2OT1Qy9kWMOm0B6HAvCwDRIGebD5R0
	 MocW27WyraMqQ==
Message-ID: <sashiko-outbox-260023@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: u_os_desc: fix heap overflow in
 usb_ext_prop_put_name()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Piyus Kedia" <piyus@iiitd.ac.in>, linux-usb@vger.kernel.org
In-Reply-To: <20261210024900.1945799-1-piyus@iiitd.ac.in>
References: <20261210024900.1945799-1-piyus@iiitd.ac.in>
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
Date: Thu, 10 Dec 2026 03:05:46 +0000

> When the USB host asks a gadget for the MS OS extended properties of an
> interface, fill_ext_prop() writes them into a 4096-byte buffer.  For
> each property it calls usb_ext_prop_put_name().  That function converts
> the name to UTF-16 into a slot of pnl bytes, NUL included.
>=20
> The conversion is not limited to the slot.  utf8s_to_utf16s() gets
> strlen(name) as the input length and pnl - 2 as the output limit.  That
> limit counts 16-bit characters, not bytes, so it allows about twice the
> slot.  Names made in configfs end in a NUL and always fit.  FunctionFS
> copies the names from its descriptors back to back and does not require
> a NUL, so strlen() can run on into the following names.  fill_ext_prop()
> only checks the declared sizes.  With long names, the last property
> then writes its name past the end of the buffer:
>=20
>   BUG: KASAN: slab-out-of-bounds in utf8s_to_utf16s+0xd0/0x350
> [ ... ]
>=20
> Fixes: f0175ab51993 ("usb: gadget: f_fs: OS descriptors support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210024900.1945=
799-1-piyus@iiitd.ac.in?part=3D1
