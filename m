Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873932;
	b=zJofOxUH/XgUgz2u6SXBjgbF8CC58BIuo9hoYWdKusYQzNYVGzCchWYeauZ8hhIOTu7U
	 Pn+76nmhVNU5HQACnWV/kWjP4dGSxSHrD9l8rBpgc0gKafn+ai/q26LxaiSTWv7fI49jd
	 1JH5UP6awhG7jXY78LJ2P8sY9/w3/IXYG0vLhPs/lnl0Milarl+G5HZ64KwhxSVkyrpDA
	 xQ97L2r8qwHocEkz4kEnV/FiFlbFBgcOkcXzSYDceBwI+eQPxbZlDnsqme0Ur6VXv8RPV
	 rDI23TIdKmVrcMaVjAVrDax3VecICNoFK5AfpANUHlqEi3AP1cAnOOjBRB8Vm0ivF5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873932;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pd9/WqE/noH52yQUn7QcQFSlA7BigaZRsCO95dVlsOM=;
	b=S2sD0gbYOGBokZrHeP2jpnoKiRMWUE4DlXI8GbicnHI85buEwpsC3fvWB+n6o+Z7Q5DT
	 rFWl2pBmxO16N6bxvRklV7rlGoJVU216ZRRvYXrbY6cPO1NO9evD6lJsTbaxkMzkokFI3
	 mxhSZ4pbXKmoTAvBsXUJ7KJCVQ4I6y1UMIalmUWu7UHirjm1LcNfTiMt3851mD4uk4iC/
	 bxG2c7VkZWPf8Pw0frjDw0GpAgdIj3CM91yR/X1fygMipNUwcwKCnk6/sVCaMpJ9A3eRw
	 qO0pIVTRUbzwmRvVSdzuuhTD+qxQbPkPJ3qAGFmVdnT6BuqKE2IMRk7YHX2lTL7YsJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mLA3F+jN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38DB1608A20A
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 17:25:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mLA3F+jN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C17191F000D9;
	Mon, 21 Dec 2026 17:25:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873931;
	bh=pd9/WqE/noH52yQUn7QcQFSlA7BigaZRsCO95dVlsOM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mLA3F+jN7d9KAnWoTxcdZQQR6MjJFA7qfkdlK2ZgYIMQGOxWenEn7T0++samDmVhK
	 gp+u6pjUVwcfaL8tl4yIfieDt0Lz6Ess40pvh17F2t/lz9ZN40/IS6BbJJ7teZkzB9
	 J83n0iGXHg+87c2P8YkgywgH+DSryu0nXVD9FjjfA6SsM+FG2H4MHqm43WR3Xk5V3l
	 UxrmaS4Wh58a03VCkjugJnDEshplWHfcmznyYh0NvN9uz9SxsPfOVhbuFkZ9Pw1qde
	 3Ph40fKoPTcGKUyZZikDcTwMedeNMF6M8/Ji+v+ZyPQ9N1jFSrorV6NCbK413pM6G+
	 F49Zu7FU68Xdw==
Message-ID: <sashiko-outbox-282044@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] usb: typec: ucsi: allow retries of
 ucsi_resume_work
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261221171316.1184659-38-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-38-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 17:25:31 +0000

> From: Jameson Thies <jthies@google.com>
>=20
> [ Upstream commit a2463e239443d7a132624700153f0cb1fab13b2c ]
>=20
> On resume, the UCSI driver will re-enable notifications by sending
> SET_NOTIFICATION_ENABLE. The LPM/PPM may be busy during system
> resume causing SET_NOTIFICATION_ENABLE to fail and preventing the UCSI
> driver from receiving connection status changes.
>=20
> Change resume work to a delayed workqueue to allow retries on failed
> SET_NOTIFICATION_ENABLED commands. Additionally, cancel resume work
> on suspend to prevent pending resume commands from impacting suspend.
>=20
> Signed-off-by: Jameson Thies <jthies@google.com>
> Reviewed-by: Benson Leung <bleung@chromium.org>
> Reviewed-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
> Acked-by: Marco Crivellari <marco.crivellari@suse.com>
> Link: https://patch.msgid.link/20260904234124.2336922-1-jthies@google.com
> Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-38-sashal@kernel.org?part=3D1
