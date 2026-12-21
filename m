Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797884976;
	b=M92RTCIXGAiU0q/cRccpK8nGe+sYYmzeJuQ3UlZ/8A0HLWIhd8VFFTtS6Z9pF6osBOdO
	 01eJoBw3IeE92Wx1uL8Dz6z+ltGkMzVxnmQemcu3msZo7nR/OELDwLdGFiHgLFSDcdS+T
	 JxosZbSkxhqCTq8uxXrkcvfz3A1UD2fnA53wAmCjlRG8+Ab4Y4CFiyMZCP8kpgpym7U1a
	 cyQczExXkeCBcfNwQ+NDGtbFj3x7lXCeNFcfiEkNv7ehHpcjab8wNbG8CPJTQAwwiZB23
	 QHngyIhOHQ/+hpCGM3xpK/9ICv5CsL371YUDI+Q06ngDFNKUii53LF+B66Vg7NpFGNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797884976;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=L18hhL/SlztJi9HsVfRf0GmpMRAlx4qfUOThDzsEonM=;
	b=nEijOG+IaYrtItlpTkw/5E91DZEpUDyZECNvvYGWN36bWXMcOTiwyq1UknqjrePefpZy
	 izSX9Z/DGjO+gAMxsNLDFlInrctEKmDBEmjMoYyLM/JcEQOtAVflZ4ZiTZ0tMLlfmrLxG
	 2Bk1H0xqB9J0vgZtu7qFCnoJnCrp/tETl/Z5KVBrh2XXfmaoL1RnQkNYV/W8v29ki1VLu
	 ifflG+BqJRTY2Z1APoxxRG/DLIfHav8yNGtm4Pi6SvyGBkFpOeIqdUvSnoBa8wdIRfmNz
	 ZcP/ZqiboIniDwxMSUNAG2aEoTMObxgnMzN7DBYIOsZuZK+4ILmXO4KDT+XlmdaqWmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GLwH/5A3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5E43606A31A
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 20:29:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GLwH/5A3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AC071F000D9;
	Mon, 21 Dec 2026 20:29:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797884976;
	bh=L18hhL/SlztJi9HsVfRf0GmpMRAlx4qfUOThDzsEonM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GLwH/5A3PiYlU1TWxDrrWGXAPKp0WXTcyvvUt6MTpZAbWYeBqLpPPecChpFx1fIUQ
	 sxVurVVoxFJnMiLjnz5z8zYIqh+ng9F+8KLJpYAgDSxnovZ0Xq78bpXuTeSVgcGXUg
	 cO/ejEzMh3ZBRhwkBVsjRpmSClBJC1XdDjVuTv0QtO/HmiFrFAMB+dwCBjF7UDIHel
	 vzN1s/FhP23DZW1vTqPKTe3xQeZG5RYRMSsL9fck9xjKchCTuSCRDGYjAH6VVRspbH
	 zzqTFrWWKGU2twTEBFVbZ+c3ImhjIYLEMu9UdzE0sw1gqUrolnN/KQH+Hut/q/3Hg1
	 +u7KWWa22nsoQ==
Message-ID: <sashiko-outbox-283253@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: host: max3421-hcd: do not hold hcd lock across
 kthread_stop()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Keqin Zhang" <2024302183046@whu.edu.cn>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179788434501.243262.15742925596320888846@whu.edu.cn>
References: <179788434501.243262.15742925596320888846@whu.edu.cn>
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
Date: Mon, 21 Dec 2026 20:29:35 +0000

> max3421_remove() acquires max3421_hcd->lock with spin_lock_irqsave()
> and calls kthread_stop(max3421_hcd->spi_thread) while holding that
> spinlock.  Calling kthread_stop() in atomic context is invalid because
> it sleeps waiting for the kthread to exit, and it deadlocks whenever
> max3421_spi_thread() attempts to acquire max3421_hcd->lock (such as in
> max3421_handle_irqs(), max3421_detect_conn(), or max3421_urb_done()).
>=20
> Remove the spin_lock_irqsave(&max3421_hcd->lock, flags) and
> spin_unlock_irqrestore(&max3421_hcd->lock, flags) around kthread_stop().
> usb_remove_hcd() has already torn down the host controller before
> kthread_stop() is called, and max3421_hcd->spi_thread is set once during
> probe and never modified afterward.
>=20
> Fixes: 2d53139f3162 ("Add support for using a MAX3421E chip as a host dri=
ver.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179788434501.243262=
.15742925596320888846@whu.edu.cn?part=3D1
