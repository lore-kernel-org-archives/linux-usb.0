Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391515;
	b=dk5SKch3pbJYrchrNB+VGKa2quzIgs/wxV9o/j9nJI/CCXBdDm52g/2NA9X+MwgvKbwl
	 RGynHAKp/zgPTgYXwx69Vynb2skY1ewQ++f+V0z0ptcZVacXq6pIbv5T6zyJWW3+7NuNO
	 J7fmjaWwGrvMswS/5cUQ1NPoUJIq8oeQBH/8U8kLex4z3Uhr5jJwEyVbdlQGYF+ujeCJR
	 /4Q7UvnVqhgNZvYNG5FpTy8atvgpBDkmscpfi/DnbTBx05h2dKW9+hTOqf2pG+fe9fqe4
	 DBPQaeN0pe8BhXaGMRYlVjM18cUZ3IyXqf+7Y7tIfW0yGEYvmhBzycVriFS6a6RlJ+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391515;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Vw4jLtY7vIP2kCFmTM6R/MnbmAnfN4uOD+1nSA72ZQs=;
	b=zxWdT2Rqa5nS/91r1DCcCInciPMNKhKIyKS8T68KRX4oJ2T2P7p0dZ7ADZTi8e2//JGA
	 oRgIHyHZ5zrrRyNj6nzkrtP8dshv2WL5qj2bJnPt4TqxikWAHmEOaDLzSqB82OuMcLrSd
	 9kG9LAhWsFZmOHzH60HPtCYnO7gXC1stA2Sawkgly3gTuMCVDzlz7I3o/Ho6f1uDtA3qb
	 9KIRutuTe40hjlh3DAcXDmoMdSvG14yIE0nv2s1GOGEGUsETwb+x2yHXPH9AEOPVNSbqy
	 VDlFgAWNfg1HRY8wWeq3VS+ipKXtoLXmPxV0+hqqFdlHgxeFfjJ50CAWl1ySywKg94w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h9XQrpRl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 539EC606A31D
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 03:25:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h9XQrpRl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E14CA1F00936;
	Wed, 16 Dec 2026 03:25:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797391515;
	bh=Vw4jLtY7vIP2kCFmTM6R/MnbmAnfN4uOD+1nSA72ZQs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h9XQrpRllIkk3n6PGM/CfXr3xyhusULfKSZAKPpVoWfDf7VMEsDdV0TYoZLLLTSzo
	 9cgc7KvI9QPvrSMwwnzRZTyJ7cQsERPb7pI6RcOZmdEFJw9gQrbkMf1cAXIPDyYUVN
	 IZMog8zx0RjuF9DYFqjU/2kZfoSKSKyYR/DxJjoo+OVaze4x296UXOA3fCS++EyJeu
	 iHECcBYDMuUifyjk1niBdm/qFaKYdqyBEAl/ibeDZlYNDNSyIzbCvEXCjk/UPrfcme
	 2SgMNxQFL4DloRICmPnPHscWocEz1QYIQGRRAlZibN2OS3PdQYchF1zfODwUnlGcR3
	 XsSN8/Lcy0qEA==
Message-ID: <sashiko-outbox-271970@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/2] usb: typec: ucsi: Add IT527x/IT885x series
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Amber Kao" <ite_pd@ite.com.tw>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261216-ucsi-itepd-it527x-v5-0-e6f5b04d4556@ite.com.tw>
References: <20261216-ucsi-itepd-it527x-v5-0-e6f5b04d4556@ite.com.tw>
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
Date: Wed, 16 Dec 2026 03:25:14 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-ucsi-itepd=
-it527x-v5-0-e6f5b04d4556@ite.com.tw
