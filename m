Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841356;
	b=XzAoawe8/kGRZPTgXzePdl4/aYgl7pya6W+vJqvyoesiXK07ds1JCw/KgPy9c/bHXhK+
	 fr9s2MJu204OOUuYbPeGLkGuniZ2esYirhj6Z2mMUDe8NulWw7K1EbfFNrxVpMHAn8uS9
	 TeHp0hutThvl27A0lDXtFlGsxEiT/u2CRChVyKoIJ5lqCN1K07ZVzobvy1kNQ0JSwTtNA
	 J60R+KP70HVEn1EsBH1GNdtWKi8kc9sdqDT1CnCkTmLQe2++TxMrBwQbG7ywK93NYc3Ye
	 eQ8+ooNV5iU6jUbWFz5qAyDT18umCUKn+3l/YqC7YT9RQIM9yVRDSSB4wDTroKvnfjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841356;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=H8JbP6YFiIvb1yM0MKAw7WlZAOd7cNsy11xxGFUWJh0=;
	b=AnOkmm/k2mHxCAQuXE4rqg/1XD6lcLibdmnpIpQVNO01VXhdcsdP0z/qcrG87cm4eFvh
	 9QjDLhBijYp+aJvKQTi7v7CpMhwf+ocK8/5liMMbqTVPLTCbjfsf9Rh2dNkKFot/7WvjN
	 5aCodl8BqEmHFYMXrOnMNByk/KY4OSE09XjW0Tjb6UvR6/WBkwPxCvtS+qtJNyecZsmtm
	 xxzm5ZrS3p0a6/S3dFt2El5iTPSvyrETZp5p6XG02DxvvrbGSeiFvir6+I8ar3/r2G6vB
	 +ttbdd5MaUX5ps8KFnFKW8WdNkix2d1UlsEMcRYubM0f1eqQofC9uhY5a+C7X7p2ImQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LhDXQA4s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AB77606A32E
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 18:35:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LhDXQA4s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28E241F00936;
	Wed,  9 Dec 2026 18:35:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796841356;
	bh=H8JbP6YFiIvb1yM0MKAw7WlZAOd7cNsy11xxGFUWJh0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LhDXQA4sHuxSxqJkmLYoub3nGqxcZRfApjfBx5qWQQRE7AFTS9RQ76M78dQytK54N
	 +jbahiBs3su7tASRJ/a+VWZCi1TI0A336iZ0j94Yz/6LfrwKoWkFKFZzEOrtee7IIi
	 THLrtQceNcNVA2n9WYesdsscf6T1BLKVeFLXtCTJynsZ2G5aHqMOspEYr0gI7EX2eW
	 8JVwwE7lXUpyWf+RHaz4Hc9L4IkuGa33jbmjMFntFOlwfP0cF1uNeODGtnhcR+jAG1
	 24lMQXWy+rBJrMaUiSxIyU9TeDSRqT+oRvSwu1SMicmDTgnyamL6KHyCh4dODNsWPH
	 JIXPZ/OeA03XA==
Message-ID: <sashiko-outbox-259373@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dt-bindings: usb: cypress,cypd4226: Allow pinctrl
 properties
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bjorn Andersson" <bjorn.andersson@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261209-cypd4226-v1-1-cd2e994d438d@oss.qualcomm.com>
References: <20261209-cypd4226-v1-1-cd2e994d438d@oss.qualcomm.com>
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
Date: Wed, 09 Dec 2026 18:35:55 +0000

> The CYPD4226 binding forbids pinctrl properties, causing dtbs_check
> to report "False schema does not allow" for the Arduino Monza
> controller node. That node uses its default pinctrl state to
> configure the host interrupt GPIO.
>=20
> Drop the CYPD4226-specific prohibitions and the explicit pinctrl
> declarations. Let the generic pinctrl consumer schema validate these
> properties for all three compatibles.
>=20
> Fixes: a11d61551ae9 ("dt-bindings: usb: cypress,cypd4226: Add cypd6129/cy=
pd6229 support")
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/r/202610151448.T0qpz4x8-lkp@intel.com/
> Signed-off-by: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-cypd4226-v=
1-1-cd2e994d438d@oss.qualcomm.com?part=3D1
