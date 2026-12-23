Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996551;
	b=AWpIQ2nkeu4vSXIXe4BwCVy+o+6e+33H1jrlnzAr5eyECTWUMcnaS8wO1NN+gNk/HNGO
	 XUBh13193vNduhYJRFceNlq35blRKeeWNbsWCBsoEUe26Rt/AS6cwZ4R0hEtSF10+3nmY
	 qmq7ZzyWB2YCmRd+LCmZrm655o3xn8U7g3SXHMPZpoJUvwU8T1vvvpg4rW5rM4H3UAIRF
	 fSSEij4TzR1n8O5jqDpeyPpAZt3N97wnuOYKJ6cKJi8ZqJvsNy04yPPE50B9GmIXTfYjt
	 DNgy50auGaCzptLnqGbIAMrIbYittLL2yBUCRS4jgKKi/wB3JrjrM6eeB33JvJv/YOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996551;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uYuzV9p5iN/jFSdFppcLjGe1vHtY8rCxtNkXusJS+7w=;
	b=thZnHoNQRo3LQ02yf8QbmGb74qNo2bgXcP+PXja2ZOCXkv/BIwVm3sV+1gt4auhoQfsT
	 7hpPFrdSPGHJJ3ts/Czzq4dCGfuRKCOxpBFyG/0D4lrb5G5kyXjh2Uwc0/qlD5lHQjQYO
	 hwrVGgHD+D/b2YcoEKPVim9OzJw5NvPLEny+T7oT7FvzuVzKczCFQBOTea4Fk1r90nV23
	 6bMbN+7hAPrV0o4TiMKX5X85g2KuPXzWWtLcQKMOpyvrWJ9iZXUoEzkVEre3dLznlvQOz
	 Dt4PYjHmzY3MraUaxQgTP0mxDv1Yq04nLNcWopqV76rTz2JBQQ8/4UQQ7RTxabSY8Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O8YkdCg/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2488606A336
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 03:29:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O8YkdCg/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47F5A1F000DA;
	Wed, 23 Dec 2026 03:29:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797996551;
	bh=uYuzV9p5iN/jFSdFppcLjGe1vHtY8rCxtNkXusJS+7w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O8YkdCg/u5vlfAniBIXT5q8G7LsIrloToarTLvKekkKzpwx2L52525M1YkuVQ1lVo
	 z7Y5xkhFW7y/efdrtVBYNOCL0x7snmAKAmFEE9gPRGQaRF3KXmiHt/dq1EpwVkL9jz
	 XTcwfkYCrB61flAIUp75qkBDrOEJeJteFi9MDVJf/hIIoWCqGbHKuzeWNmtpBlPQT2
	 uDmJLMLhgZS4Y5VFJAhJVRrwdqWMME/Ofuf//7vCaq4Szy0z+BHvlrj+weZFZY2wlY
	 yAICtLlrkDq5ONWmDPu/sYcr7Yt1oVHLVueXCYEInf/dHB3lubE+PkjXn9KAHpIxPp
	 b7yQWZ+F5FF4w==
Message-ID: <sashiko-outbox-285391@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: storage: Ignore UAS driver for SanDisk 3.2Gen1
 storage device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tom Hu" <huxiaoying@kylinos.cn>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261223032408.919843-1-huxiaoying@kylinos.cn>
References: <20261223032408.919843-1-huxiaoying@kylinos.cn>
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
Date: Wed, 23 Dec 2026 03:29:10 +0000

> The SanDisk 3.2Gen1 flash drive (0781:55a3) intermittently fails to
> enumerate after a warm reboot when bound to the uas driver. When this
> happens, the device behind the VL817 USB 3.0 hub (2-1.2) times out on
> the xHCI Address Device command and is eventually left unenumerated:
>=20
>   xhci_hcd 0000:04:00.3: Timeout while waiting for setup device command
>   usb 2-1.2: device not accepting address 4, error -62
>   usb 2-1.2: device not accepting address 5, error -71
>   usb 2-1-port2: attempt power cycle
>   usb 2-1.2: device not accepting address 6, error -71
>   usb 2-1.2: device not accepting address 7, error -71
>   usb 2-1-port2: unable to enumerate USB device
>=20
> On restart the uas shutdown callback puts the device back into
> usb-storage mode and calls usb_reset_device(). With UAS enabled the
> device intermittently stops responding on the following boot. Forcing
> the device to be handled by the usb-storage driver through
> usb-storage.quirks=3D0781:55a3:u made 300 consecutive reboot cycles pass.
>=20
> Add a US_FL_IGNORE_UAS quirk for this device so it falls back to
> usb-storage automatically without requiring a kernel command line
> parameter.
>=20
> Reported-by: Tom Hu <huxiaoying@kylinos.cn>
> Tested-by: Tom Hu <huxiaoying@kylinos.cn>
> Signed-off-by: Tom Hu <huxiaoying@kylinos.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032408.9198=
43-1-huxiaoying@kylinos.cn?part=3D1
