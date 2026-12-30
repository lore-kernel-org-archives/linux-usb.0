Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644554;
	b=3WRrCI3qERV2QRg0CrSeQUEdhcg+h1Txp9rFWBWONrZA4vJA7u/6zE1GaySP5nz6sWuT
	 s3RrY6uWgGR175vNREBk1i8hYGHWK6X1FvbLQkHzD0JLGG720uQQE4tmr/Fz/Mr+gFhDI
	 99dPeuw9L7s8IEKKHPaGAuAYZKUHAQ5LLaCiHNimglSpKN3GLvd+sGB9gsoRgm+6NZifi
	 ietpdnQTS0pNIiuBBM4eJKcMu1tgoMIU8NK/uw5D+JULLnMjHziLK73UvBslWZPSXQEF7
	 87DvZ5HfFJVgHuUJpgsLHi0Plz/CvePX+XUI/500jBDa6A2key5zsCs9WuM4nNYBMVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644554;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5NcI5rReVjCpBAgIXQ1b76advF9WKjMdBsP7ISisHBs=;
	b=WcM/AjdqHYrE7v0qgvDyNWx+kkwCk7PtTnJkI3Uf5hyoW4rL4X355ndrW9lMiVWKS61u
	 wVtUX4D7GrzRmhByQds8YUClOCoSl03Tz22LuP5ZeuLTdjDLlXbEXRtJHsbbk0Ft4MJVO
	 mpeadkr67lNd9UkXP4ADIodJqzIOQcGMyL05h3hPDDI9b30/nE3gubFKMd0d4EDAQUpJT
	 Jib+4piQbspGzIGpMcCyV1ZDAYi7obaY14uFHWKJXgud6CoMkijCiZ1IlXHE6ls0TQPdd
	 XNT6Q2DdhyA9NvrDEjJ2dOlVuKv3oozAV3S4428dayO3Ldv4VMktm4xBaTSrm6e/VSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fe8orWMU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACADF606A31F
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 15:29:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fe8orWMU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F6DE1F000D9;
	Wed, 30 Dec 2026 15:29:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798644554;
	bh=5NcI5rReVjCpBAgIXQ1b76advF9WKjMdBsP7ISisHBs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Fe8orWMU3/0xU82wzQcPcOTTM1sfWF90s/O77B6WfH1xvUeLynHrviO7+3wRbBWyI
	 bssMBpzhq+n1G3+f+wUstDQa3ShH+TKfwVC4rk4n2V4UsC24qUFGCEn/m5ITP8FxSh
	 stzAIZmbIuM8ycaaokiY5DiyvFKuV054KyY/00QJAcX5D1d9vbXWFwIrN8oOvIyMB1
	 wJOI3p1nN6a9hhUpCarfTqBM37OrYKqMRwVVFPkNmyi4SMFTutp/MbfPyG9dQPR1wu
	 6QCFFKc6e3af4lsJIBcjiPEO6cskCUwXdIVx6gbHMN11k1ZP0t/KpCMntlJyDA/ZxS
	 R4vrAJiqKk7cA==
Message-ID: <sashiko-outbox-292987@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] USB: idmouse: skip image validation after failed
 readout
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanye Ma" <yuanye.ma20@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261230152110.72847-1-yuanye.ma20@gmail.com>
References: <20261230150312.70417-1-yuanye.ma20@gmail.com>
 <20261230152110.72847-1-yuanye.ma20@gmail.com>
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
Date: Wed, 30 Dec 2026 15:29:13 +0000

> idmouse_create_image() breaks out of its bulk read loop when a transfer
> fails or a signal is pending, leaving most of bulk_in_buffer
> uninitialized. The image validation that follows runs regardless and
> reads the border bytes of the incomplete buffer, which is a use of
> uninitialized memory.
>=20
> Only validate the image when the readout completed, and otherwise fall
> through to the device reset with the error preserved. This also gives
> userspace the proper errno instead of a possibly bogus -EAGAIN.
>=20
> Fixes: 4244f72436ab ("[PATCH] USB: upgrade of the idmouse driver")
> Reported-by: syzbot+eb269880649b099d5a49@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Deb269880649b099d5a49
> Signed-off-by: Yuanye Ma <yuanye.ma20@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230152110.7284=
7-1-yuanye.ma20@gmail.com?part=3D1
