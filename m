Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797930827;
	b=W30v+Wt1Bms/Ii0Tcf9qY2YjgGPMmxZxg8RGG2vFnJwvh71RgBd4FC5PtzSREEx/r8ph
	 u4qDx3nOfzv2Tt1mr04Ug6afFZRnhxHboJ4OQdudm+gGasQ5nm5HjQ83hi+pAlrQSq2gU
	 yvqzVLWejboiHFEfevBt+1Yx4K3579y5/i64U73LK02s5N+bQR7raNC/TMImap+ygS+LN
	 PeyUmo4sTN8a1HOgk3FM8X3i7/ZAl9B6VQXM0sENAJ+ro/v19jgdpcWQtIuJiNH6QFjoU
	 cBHnIiFrpFJG3A+Bv9cqOJPFDgP3w+TnMh0t32zIBUOHHiBmbK6GYB0kNdHYCef6FCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930827;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HIVAciO4NstzGFVi6lrV3donlvFV0Vt4gd8S3EhhQ2E=;
	b=4DDUlh8Xf+YUD7QRFbSGcjssgqoAdbRr7LmOqffLhhJyCCWyT12SDXiLqgl2vlOcllE2
	 MyqeUsgYX9KCvOTLd5KGTbAXPSckDJWjQ8CixNvVyo7uCE2NPBPV1vFb2ncQ6BaKqCKId
	 /AtOxzKHG+CMyhelC1LO8Z2gtCcHXnnKVS2yGgJrplzNPRFiWvuPfdUMnDYfUuv34og1g
	 5NhJ8jK9/Xss8783qG5zs9GG3cl35pWj2pUjYlywPY69gUaDJb6CcbqXV5/DK+N42PwKL
	 a4SACA+G1Lxqu05z4KvoVFlH+XypjLiTRYB5X4JVc3k18ZkjssG+e27MQYEIZZMrziA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WAfcX5ND;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83F86606A31A
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 09:13:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WAfcX5ND
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DEB31F000D9;
	Tue, 22 Dec 2026 09:13:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797930827;
	bh=HIVAciO4NstzGFVi6lrV3donlvFV0Vt4gd8S3EhhQ2E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WAfcX5NDTF7IyEgEloFzrepX4NNLF0tP/gclpKo6C2q2b0LIxt4Rtt4TV3nG+P82f
	 IWHgauEh/Kt2zQFBURApnapLyTGVly3WF6tLZ4gHFCpCNm7fXeA9tcN0ekzS+7Au80
	 DjyW+JSgKC6Ko1hvU0DgNMBDHvU9RcsJq5BfaCr66kzhiFq8RvC4jKLOiANdSPefxc
	 X2Hh2X4FAWzmkDwWs6WxD9R/+MBh6OSRLtuNxPqO7kYCpaB9yByVYFN3eesnRKuTbl
	 A6R4RBkE7KTYn9L+SMbToRty6AfM9GOUeK4i5C4csri5yaL5zRtU2tXfjlYqJG/C1B
	 WW2orA2pumgxg==
Message-ID: <sashiko-outbox-284060@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3 0/3] net: usb: usbnet: fix BQL reset and
 disconnect teardown races
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yaohan Li" <shunsheng1218@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261222084816.1993819-1-shunsheng1218@gmail.com>
References: <20261222084816.1993819-1-shunsheng1218@gmail.com>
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
Date: Tue, 22 Dec 2026 09:13:46 +0000

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222084816.1993=
819-1-shunsheng1218@gmail.com
