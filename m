Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099132;
	b=gcUk/M6rxaCKs7MzUxwJMy4h46CBwN7327a5ShqtNYrvtAEyL54w7O/wboUeW4nEA04X
	 EJETCk217gEGe8CLD1GINy1CBtf2oeBzalrmML5EXFLnQaLsuYAzoEy9Nr7/PoW7ooEuS
	 JKo9sIBHtpM0krhk7eO6QY8mKVVWBzCq2FIocEFaqyVD+PyyWDwHhP2HAy4cYlTsrkBxU
	 R3P0DgM83KnNEKh4niRDiO9lFjccN/1IstKfVFp3nd4pl8sKgTddjveRjQCNo0tV00kw1
	 X0RQ4L5V+m0XKa7+WHS7vO8ujQUD/DiWjg5+3zdnRFDk/PqJTgFKJ58hYC0j5PBHCeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099132;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=I6DysQDuJLR7ZR19OBGf64ysDMhWIBlOGlI/uOt9QEg=;
	b=LyYZmuNjYZ4hUwSFOLe6GTlDUuYMQNS4AEFEXs+drivP0aqXo3xy2sh9Ekex/XHbtGmz
	 SkS5SqyQZ4vxYVeMsSzVd47NCjdoC4r6T7ydFzPLWbGlNO8IfaTldAaQ8ApyhxRg3ZvHV
	 COUbuHJVWlpcqG8x8q+UtT1tSh/X85c8VM8JAppWCZot0gbkQIXz2ZBwd26QFgvCo8MdI
	 lJ3aBQKEj8RAy7JLhHDD4vyPrLZQRvVs9FbeY50HP2MmbQskshMQ4t19HcYnJlchxkrba
	 3yurgh+e+zrUt71Oif7xBJgBnCO36cRDQeBzOtq1v02/KgvJiZrRP/CsiWWqSBJeWfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lPeuAlCU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29479606A31D
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 18:12:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lPeuAlCU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F24C1F00936;
	Sat, 12 Dec 2026 18:12:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797099131;
	bh=I6DysQDuJLR7ZR19OBGf64ysDMhWIBlOGlI/uOt9QEg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=lPeuAlCUe7mbZqn/kpaqCPoAQRQA563im+wnlB2Exrksbs/GmWKSPB6IZeUPpeztL
	 cLLCrSgohfpErfPCIiKxxh7ce4PnQE/8i/+FMb5zFoK3Knm3OrAJjcwDXDQusVVyOZ
	 zBuGJ7U5W0zpacGKThKTxADUujmK8brnXtCt7pM+tsYLInsohf2DsZnYj1evB7Cef1
	 NL1QwyQ8mQIAhP3OaDEKCJxTQANnjkdYeM6czZTLfRg48jBmvA0T8X/Vc/whD7ntRm
	 rdRBopQ5b31kjyU+WWGuzFsg2ycOgkjvBczKys1QX8EdhbG45xDC5LDDmk7x6H7mmN
	 Yx0TMLjkaKbgw==
Message-ID: <sashiko-outbox-265857@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: usb: generic-ohci: Restrict
 access-controllers to ST STM32MP2 SoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marek Vasut" <marex@nabladev.com>, linux-usb@vger.kernel.org
In-Reply-To: <20261212180757.160633-1-marex@nabladev.com>
References: <20261212180757.160633-1-marex@nabladev.com>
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
Date: Sat, 12 Dec 2026 18:12:11 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212180757.1606=
33-1-marex@nabladev.com
