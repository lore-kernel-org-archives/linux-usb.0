Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491438;
	b=VmAE6T3xiLmihmXofRSrLBBzCmDQQKvOh6D0ST3I/JUJE+SAQ6RKnBzRIwiXl+gIflU0
	 YUggbtealjsGUESPWmaZQJ9Qc2DIJTxU+lJe4h0j3FNAZcr4yUbJqC+T6Fhl1qj8kTjoB
	 REKn7Fl83EprKQVyqjKA8Y+Wn7MJbQQYrcYc+lzG5Pnawl5hB4rp0Dq9mDUeBtvk0k8e8
	 sf0Sb1s0Xr5iSd6Np/c9xuWyuGssg54/tyvg5umJnJGv+rNAltowRvPCNLBFwEvxAzdv6
	 jXXXlh80rJ2nj0OLpPn1PyAW70kkr0b9YdS1HQz/Q1GIoOJAVEGsZeOy8Tk44M2/xyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491438;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ov1Mish1tI/XQ3Pf13z2vhNwZuBnMNWEXTFEka9/ZTU=;
	b=ij/UTUg7ofOJQ0cL0XR2jFiADWBGD14ko4LunKpGx1w1EoVebTcbePhUjynOBa2GHTla
	 Gw3X5lsm9B4Cdx1vq2W2lsjR+FA+dhV3jg5SzcmCVFsap2epR1XXdIG/GbryYCBIDsW4z
	 H1JTbhf1a8dXiCtX6cK0eQlYfDacyYg01od3can45vxivTBhlM7DnSfX5HVZk8urS+Th6
	 Su3ydk+0S8Ayihb2BKpkt5bnBN3xn2LrumXvuY24md3ykj+io9ggrQDp1Ze8yZeBdOpDA
	 q9LtaWC1LpZMnifksvDUS4qwmvxn74DP2Z0zNKZxvA3ejMFaV88SdYfbqFWrwU8fAQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXvCBidM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3EA1606A31F
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 20:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXvCBidM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74B2B1F000D9;
	Mon, 28 Dec 2026 20:57:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798491437;
	bh=Ov1Mish1tI/XQ3Pf13z2vhNwZuBnMNWEXTFEka9/ZTU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iXvCBidM5GS3Cae0tmyNv0fjMUhiA9jTP+qah8r8tyA7DcRTql37U5SoNbQo145GA
	 mm1/3zCh9R8jf9dRracaopBdyZTV0zn1uUPDbcuV6lUB7jJmTDCs8xWfc0lV81oqEw
	 VRTvg5REiEA/OmSfUEwGu5LYafkOyJXtCaLOKGSzBV4wIKYPR5KGFeXf19eMc0PYjD
	 J+ZAzv3Pq1LiOP+n/Oi1qoSaDI+2nQ0+Ylyz5VzwjfgypJ/IHFFSBJ5rf1gfPPjpvW
	 Mx8YfuEOpef41sH1szEn1R+hH0LYjcECpvReh/xtubkWC5s4+jnVZRmtnwWnSjtXpW
	 59czMhT4yAP/g==
Message-ID: <sashiko-outbox-290863@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: host: max3421-hcd: Stop the SPI thread outside the
 spinlock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pei Wang" <wang-p23@mails.tsinghua.edu.cn>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261228204736.69200-1-wang-p23@mails.tsinghua.edu.cn>
References: <20261228204736.69200-1-wang-p23@mails.tsinghua.edu.cn>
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
Date: Mon, 28 Dec 2026 20:57:17 +0000

> max3421_remove() calls kthread_stop() with interrupts disabled and
> max3421_hcd->lock held. Waiting for the thread to exit can sleep.
> It can also deadlock if the thread needs the lock to finish an URB
> or select another one before checking kthread_should_stop().
>=20
> The locked region contains only kthread_stop(). Drop the lock
> around it, as in the probe error path, and keep the existing order
> of HCD removal, thread shutdown and IRQ release.
>=20
> Fixes: 2d53139f3162 ("Add support for using a MAX3421E chip as a host dri=
ver.")
> Signed-off-by: Pei Wang <wang-p23@mails.tsinghua.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228204736.6920=
0-1-wang-p23@mails.tsinghua.edu.cn?part=3D1
