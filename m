Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797677517;
	b=ev3M5gQsJHt9q7w9ow6+ry65PRaTQSUxHv+l9KGitBOs6ulnvMP2Wir0QqrGAtNusoM/
	 9wSgp30aDMI5KddzltZZF00M/NSfiIxAuNN8+NIZuZl3JWKbALRnhkogcpRgr12UN4TQk
	 rhQ44hlS7/MdkLr4msFud0Xflgz85AFBDrJ0h5+VKEYXxaTw7kKfXsYFv9d27vKTzpzhU
	 oJ576spKMIdnp0JPZnTIqHL+7O8jaZI3RC3C0YDSImDK9DC23eEfXFgGcZldlcqDL+pM2
	 6bWz6n//D2fY5o+CZczCNa3qPEPhX1dCkblC0EZFqmNBYwHahVq/rp29tJCzX0vYNFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797677517;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Fs/bzrXvynOm4bbaoK41vN9+FtxtcKJWQltW5ARa6jY=;
	b=vS+PkCfE3DMDfT9eaAPrs55FYkhX9EVlmclrsprHyGwZU+aw8l33LnUZ69vFNXFHHUsq
	 OjpWz4xyJD8eX2Iy7fCJ3jJ5XwIHDheT9fCqQp5rbRcdZ22t/OH/mZQkaSkp2fJc1TZOZ
	 kIFhZueEH2vn4fZeEofwRKlMikjbc3zACx0DdoR5SNWanmulMP5aE0axiGViKVc3G4O34
	 W6uzHjZ0TXvewvqEM974m8hxkJ8xq70MGb78nUPiW00jARCMUb90kcxxBKCXNHCiBU4YZ
	 bY0wcB5F/A91CWCpkvCIujvrNwEX33iBoBqwCxnlrSIzx4yGkLfqlAwA81nJz+FoiJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LhNPdl+v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C6CD606A32F
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 10:51:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LhNPdl+v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E81011F000D9;
	Sat, 19 Dec 2026 10:51:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797677517;
	bh=Fs/bzrXvynOm4bbaoK41vN9+FtxtcKJWQltW5ARa6jY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LhNPdl+vKVie7XuRX6bIPjaJ5OX1kvPqexRkR+9Gt0B3nOvQRgYNnPME2KVNVW0jJ
	 EVcyi1C1FPK4jUXS+pyYrLBpG4lHjgPp9iQDHGGMEcg4esRE2pxWF/NIsjApcRdu3Q
	 iTYguznIWHYBf/rio7JTn5w6x13jYREL73NSIMIF2a56WN8dVqOeWbVQ04S48rbtHo
	 GnSkZLAPHA3nEYv2WH530TuIVv7LbHQdiVZEr2s1uOhn1E0AjB/VFZmqtlmMD8+t2I
	 suaTPiz86x8s4ffnIEWUPf4pVnSr5Nk2affd2xlXsYfXZlssmSiEFwXRouQltZ1WYD
	 60YoWT4MVWcXw==
Message-ID: <sashiko-outbox-279356@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] usb: misc: onboard_usb_dev: Add the NVIDIA SHIELD
 Portable controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Hamamdjian" <azkali.limited@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261219-shield-portable-controller-v1-0-3cd2ef619009@gmail.com>
References: <20261219-shield-portable-controller-v1-0-3cd2ef619009@gmail.com>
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
Date: Sat, 19 Dec 2026 10:51:56 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-shield-por=
table-controller-v1-0-3cd2ef619009@gmail.com
