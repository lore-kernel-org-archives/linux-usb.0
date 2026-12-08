Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737618;
	b=bbPNF6woiem77jMTK2qZjo1zVuXhkCX6cNH/DUdQqVkr1orqI8vlazXqMH+ctspTKHOE
	 LH99O1tvc1GFloJaHOB60MnJVGnwoQa1kuhy/IViKVXIogpDREUTPfya2qONo8tBdMvXy
	 YRE0edk42jpN8HSXnL6+jlgtS52Zcs50hkWfEYy8VkkrdKJ6sMGxnjHoVCR75iY4iKWI8
	 bR4dAAe2xCeR+JJYMB2FXeGkb/jetX0w/lfcwS9UqpGykm6vqJj/DMH0mxqezuuM7W491
	 PlXqrN3TK+lComsj2UgyLjjap3HXUgtcgPhDDieudJWTWvyCZR7Y6yOmt3uDuj3BQNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737618;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lCG3nHP1m/I8orNjc01clfQ5/9Tq2oUF95w0Nrx4H0w=;
	b=g6thHizLqGnZtm9pIAkY1chikFztyBQVUG9vjIRQ8LjN/j/E2p83zxDuW/D/Zdf4OzGj
	 DXuS2/A2A5cXPLWzcCHWDzjtZrEmB1AdJ7Q+0EomXyJh2niQtp6W+h7oDS5tVLlbsYGjU
	 PDPzu3i1O2ZKnavCPWWq/QE0Y4cWwNxSMoZjEoNvJQqXCEYrQDn8ijY3xp4rMXuxdXN/B
	 BX7xVUSm4593UtRrXPOtZbpV1JZjP0R+AddfmUdjGBEjD/ARLHfFBGt9/wejKDOiu4c3C
	 88uVDaOv1jzGHHi3zdgL7hxZxxyJUiLHz5/3dyCKGYEFY1Qm1A0XuBCnZzEqBzjwAyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PsOx/COx";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDBE9606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 13:46:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PsOx/COx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A75371F0092B;
	Tue,  8 Dec 2026 13:46:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796737618;
	bh=lCG3nHP1m/I8orNjc01clfQ5/9Tq2oUF95w0Nrx4H0w=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=PsOx/COxCzewcRvddJRF7qqQp7v0G0v4Dd2csKXI/z324YcslrxEDLtXptRbCZJd/
	 biar3bh7pPYK636wpwv9Ijm4iS7zhpB4NNSe+vUalJ8umIlC9yevi4dHooWBPChndf
	 bEkAm+U6rXjgbZNrLyHXx9aou1ULXYyJ/9+VJvDut9U6b2itmedHWgBvpKpIoRdEop
	 m7d+2nUa/IbG3p0u6GondFylZU/axPsLN6NaFqYwNlcNKxxQphD8OuktQbfxi8+2yv
	 FXjUaabyXIJc9ojHie4oZGRhGP/6OebYPJ8cvhZSsMA8i3Jgn9tzK4eVJPjIInsooc
	 R0wFOSEPUcMrg==
Message-ID: <sashiko-outbox-256666@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: f_uac2: free feature unit descriptors on
 error paths
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shuaibo Sun" <shuaibosun1@gmail.com>, linux-usb@vger.kernel.org
In-Reply-To: <e932cb12e53b482dafadb637cad53df8@gmail.com>
References: <e932cb12e53b482dafadb637cad53df8@gmail.com>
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
Date: Tue, 08 Dec 2026 13:46:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: gadget: f_uac2: missing Fixes trailer for afunc_bind() leak
  fix
--

commit 83ff0d04e8dd3cdc386f56088199a1915649336b
Author: Shuaibo Sun <shuaibosun1@gmail.com>

> usb: gadget: f_uac2: free feature unit descriptors on error paths
>
> The six set_ep_max_packet_size_bint() failure paths in afunc_bind() return
> directly, leaking the feature unit descriptors allocated earlier. Jump to
> the existing err_free_fu label instead.
>
> Signed-off-by: Shuaibo Sun <shuaibosun1@gmail.com>

[Severity: Low]
This fixes the feature unit descriptor leak introduced when feature unit
allocations and err_free_fu were added to afunc_bind().  Should this
include:

  Fixes: eaf6cbe09920 ("usb: gadget: f_uac2: add volume and mute support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/e932cb12e53b482dafa=
db637cad53df8@gmail.com?part=3D1
