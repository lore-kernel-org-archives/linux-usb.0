Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798879076;
	b=z8CaF33jGMkfvUeqCD13SbYkTJjxynsPoEvsf1MdGLnePD8gTckRRtx2MKm51xOzaiwX
	 2a6HJ9/9MP9zp+SLI16e6lBY/WNLv/tJ9iONCyjst5ABJaiX2ER36PPX8930Mrm63DbnN
	 hMNEGVAlHzufYDQOfsqkVnB1W6bt0yxlJRsnWds8SaMKdJY5zvF2lzHsdAg8B+I3OlRXo
	 vUrdyGyYfBY7DFYRYGCjiHmW9CnrT5Nl5bTN7ygDx2aRZGms3/Ql0uUGtRsOii0dV8fB2
	 rY5lwHtNJQ5keOJNLu8ISjCaD4v9e7CmnainpbnYuAMgxX1BOqEKw8qS2nuPK/+J+JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798879076;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=P8YM/3CbsfI3Acx/fCOi7OrojKabtbnIZXdDe8sDubI=;
	b=jCsRILXDJCfzlkiS4ufNpg2Bw6a74jgXJBZAtfilbjHfZR+mdWBFzSXE4Y0VfJQLhZfD
	 m+yhkPIPktaIQDGrZ0qnn7pve1fMmSvA8iCxxK8lpqm+p7VH1hLpcCIVc0X5AxlXDdFBg
	 AXB37ayaZ4xcmhGd0+Diw3VX9hbTM5ORvcCcTg2Kv72Cazc/EjXz0pKF6u5yMKo17EIax
	 nGwFIne3YWjCelbGn7/wFNs4JZD6CbZrNGQijQDx7AL3BdnEKvARf25zonM0zMPDYIAEy
	 xiPNQJmiMf10xVygjOIdWVsB0QYUJZQFv5rnD7VsCMqxzz1hOGxPkEXbdgQo3OfIg7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dosAl8S8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D71B0606A31F
	for <linux-usb@vger.kernel.org>; Sat,  2 Jan 2027 08:37:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dosAl8S8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 516061F000CA;
	Sat,  2 Jan 2027 08:37:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798879076;
	bh=P8YM/3CbsfI3Acx/fCOi7OrojKabtbnIZXdDe8sDubI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dosAl8S8ksyaanYFuMUL4y8phqmH0IrL9qzFqRCKbLNQb696KAb5Y/0GCon/KgiW5
	 iWoIu9qUgvAcSEIgOCIHUGaA1eRCDXdWyfjbaDurEYKN55NmRk/yQlOSywjoVkKGr5
	 mwpZVNXrRRYDm4UQjWJdhT+yMELsqps5fGBsNohB7Aqa6IzYZnBAgMDVlaotuEVZc4
	 y3WR/feIyemmm6H6uIieHdSePJzwwanc0urhulB3jUmv9QhNSkPlLAOK98AHlBDHDA
	 DkJhd38cdWQ5HaLabu3ZKi0vIgp+sVpZQM1ZYIWTdXkJPrr7GP+/z5pFhzF6icwpkQ
	 gyTzBC4MJKPRw==
Message-ID: <sashiko-outbox-295259@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7] dt-bindings: usb: ci-hdrc-usb2: add spacemit,k1-usb2
 compatible
Reply-To: sashiko-reviews@lists.linux.dev
To: "Junzhong Pan" <panjunzhong@linux.spacemit.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20270102-b4-spacemit-k1-usb2-v7-1-f9ff536be813@linux.spacemit.com>
References: <20270102-b4-spacemit-k1-usb2-v7-1-f9ff536be813@linux.spacemit.com>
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
Date: Sat, 02 Jan 2027 08:37:55 +0000

> The USB2.0 controller on the SpacemiT K1 SoC is dual-role capable but
> has no internal OTG registers, this requires flags which disable
> related features set in platform data. Add a compatible string to match
> the platform data.
>=20
> Chipidea USB2 Controller on SpacemiT K1 requires 1 clock and 1 reset to
> work, add constraints for it.
>=20
> Signed-off-by: Junzhong Pan <panjunzhong@linux.spacemit.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102-b4-spacemi=
t-k1-usb2-v7-1-f9ff536be813@linux.spacemit.com?part=3D1
