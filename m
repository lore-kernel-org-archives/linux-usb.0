Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875112;
	b=vDRIbt73lyvOMCsdsFITIooluCseBentZ26XQX8RCKMuoL3ZNU0T66aohmvzz0c01nrj
	 Z9uVvTvtRBpq/D0AqFR5AYPg0dhmVd7gDENWSbHxLTEKiRNWlWkmUm80IEIEatmGMstT5
	 pvzMz3Ymn20YT99hsoCrT/r6ATRDC7+q8gbp8g3HDXKYUUm4UTunuYp3aHWwUrmV1DuNX
	 V9pdqPgu1t3VElGPZCuny2OOZFIh39IseDtgW3XjQf16Kc/ZA0PCzwPDipAE2XE7MTLM4
	 j5cRK1HYCQSOVbqPHx+FROD6OLx5G/jqhHi5pI0t6j+WRcYDE67N2N1WfotbO+or2QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875112;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ga14ahm+1/aop7Uk5wrHp4ovWrI9JVludPxosGeXA2w=;
	b=PwtSnVnTed7bHySjuv5q5RoxOH2CwHzpXtrrNJCYw6Cii6XsYDE4iwyLbU7oCcRnlHgM
	 5k/gYeunY4f8IG8zSyw+xQ9lw6dDLao8hMDHWjWQykZxezkR1CY9H0VoR2VNexuvzUw+3
	 AE2T4tCCx5MZWR5uH/ShsN85c/G7lMR80MdIBc/qCbwLbhf3KMpqvp57PBjUCBttBD6SX
	 cHBX14Hw9EupaUm2TmQ6fgNEgpIX1Nuu/IsHUU3EM3wvXzMwnnGo2PbvHJMZuQb4+wzvz
	 epGznnoaboU7Sggo8WXJDynEeieKI5WVHwyv9jGRBhUc55w9KAwIXp81cju4Y0Niw6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K1vg9vrg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C929E617E578
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 17:45:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K1vg9vrg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A07E1F000DB;
	Mon, 21 Dec 2026 17:45:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875112;
	bh=ga14ahm+1/aop7Uk5wrHp4ovWrI9JVludPxosGeXA2w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K1vg9vrgPwF2p1ehVMV/4OEqIPL5LI4p7ROAt3+7adPwLvA4q00G1ghDv+2mc8fl9
	 h+nWijqSTg6CQUcshQDoQesB4pb7XNDWRtgv/aWFpEyNiAXyoC8D0vkLESukxE2Rkw
	 AuF5Y92xypJZBK/Dh5KZcc152g0PHofxMSDYXmqQrhhOwXJeEtUnfKoOXnoHCG31OA
	 qWqrziBBp1ZnV6lWvzIAbNZBemC+zneKQI+DCBEEe6RGzymFmEDTKk60LEp2Hl5Cs4
	 Mtva9bnU7jrCCVQdMzVly1O++s/MctLGzcB9DAZ5H3CkfkH60HP548fa91mH6bYSvB
	 5dblWyBI5KJyQ==
Message-ID: <sashiko-outbox-282202@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2] r8152: Initialize the read buffer in
 generic_ocp_read()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Weidong Wang" <weidongw@illinois.edu>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261221-kbug-l2877-v2-1-ec21f8d8e4fb@illinois.edu>
References: <20261221-kbug-l2877-v2-1-ec21f8d8e4fb@illinois.edu>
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
Date: Mon, 21 Dec 2026 17:45:12 +0000

> From: Weidong Wang <weidongw@illinois.edu>
>=20
> generic_ocp_read() returns without writing the caller's buffer when
> the device is inaccessible, the arguments are invalid or kmalloc()
> fails, and get_registers() copies uninitialized memory after a short
> transfer. Callers such as ocp_read_word() and
> rtl8152_get_ethtool_stats() ignore the result, so stack or heap
> contents reach user space, for example via ethtool -S.
>=20
> Zero the buffer before reading and allocate the bounce buffer with
> kzalloc(). Zero is what kernels with INIT_STACK_ALL_ZERO see today.
> The 0xff used for failed transfers since commit f53a7ad18959 ("r8152:
> Set memory to all 0xFFs on failed reg reads") would make busy-bit
> polls time out on an inaccessible device.
>=20
> Found by a static analysis tool.
>=20
> Fixes: ac718b69301c ("net/usb: new driver for RTL8152")
> Signed-off-by: Weidong Wang <weidongw@illinois.edu>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-kbug-l2877=
-v2-1-ec21f8d8e4fb@illinois.edu?part=3D1
