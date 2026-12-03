Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796268771;
	b=WSpmIp+pCjy4ulRzxnpd1zXvuADoHCvGBtj8pFsN2LJ1ed+Mtz1pCuwY9+NpW5eeGS08
	 KgC+g9256me9+KoKVT9DZlypCfWWXlBarMdE59D53Co54FM0IWE4SySn2810aaV5rZ3vG
	 k9ihYf7f+arUz9CIPFvDCvqHFuFLc6P+Vxz/Si/Tjpww0htXEuAPz1MzFj7ApDDOaWDEY
	 p+lMX+Tn4XvRvprxHhAoJux8+oM4mYGBXaespiVpbNjihXUPc3Np6OBFjsha8YKKhD73u
	 0VQbhKd76XLgdOMcZ0TjIZV5XHpewAZJ1OXuuiEP8JizxwVWnXvbX9vH+iqWifXdt5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796268771;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=rFH/XrcLKq9lwhduA3xqE8m+uZAzLoBYt4qJnCb35nY=;
	b=ly89sWJjUlHlS2bZ77BCYUTqqAK1Ivky6PQuTAXUhPQL6aeGT14vDKzHBERqmJYv/NSf
	 1QCkqxAdwhyidNNbHju5SP4vgMrlSNJGU8j6R7HiWrBcGb0jf8/TqDSIGZ/ysOc6alxR5
	 L4GqDSNgbSmgVQFs3jcv+8jtAGzu3U3SCV1fAxijdboIuIgSpYZLtRsf6DMavsw4aRQBp
	 GIAutC/RM3mwNcEOd++5D9wGyIB7gFaa6AG7LKAcuThv/6aUe4A5aLohdkYQNMvOte84R
	 yb8PDpUBnUa4mTajCRFR4xX5ULjZSao28osUreQlQOEkV6gB2xvDKFtvJoqD14p7fOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=csBvqUNY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DB45606A32F
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 03:32:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=csBvqUNY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA5AD1F00896;
	Thu,  3 Dec 2026 03:32:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796268770;
	bh=rFH/XrcLKq9lwhduA3xqE8m+uZAzLoBYt4qJnCb35nY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=csBvqUNYzAawUKDTBMf8lxJzCqCALl+JU0in5X8kUVe1jyTC8pML0Sy0jlqYDtCo8
	 TsqwsPpUuNf8c9mCpJmjDwF7yoItd7fLDV18geRrQxTf/G5ig8ETSgCelUdMz4eYrb
	 lKehyH9gz2UrH+9IaD+zTAWDc5fYw7XqTCjm9H4/M+7kh14T05259J+b9xNr6NZKUm
	 N42/HdcKrOlCOtDXy+brMRY6D0fmvfZKWImj12E7o2VrxFqIejIEJ5/G/uquedjSsj
	 zZZN3UglfgVGhCnejUTJf6M/wgzd/BtmiMjVRIxrfA+EgS1Tohi2SuBNev88HrvNsh
	 ocTwFs8Vb/pzQ==
Message-ID: <sashiko-outbox-247094@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: typec: hd3ss3220: select REGMAP_I2C
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pengpeng Hou" <hppiscas@163.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261203033012.56278-1-hppiscas@163.com>
References: <20261203033012.56278-1-hppiscas@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 03:32:50 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

> HD3SS3220 initializes an I2C regmap in probe. Select REGMAP_I2C so that
> enabling the driver also builds the transport that provides that
> initialization.
>=20
> The issue was found by our static-analysis tool and manually reviewed.
>=20
> Fixes: 1c48c759ef4b ("usb: typec: driver for TI HD3SS3220 USB Type-C DRP =
port controller")
> Cc: stable@vger.kernel.org
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203033012.5627=
8-1-hppiscas@163.com?part=3D1
